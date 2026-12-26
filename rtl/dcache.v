/*
  dcache: 16-line direct-mapped data cache, one 16-bit word per line.

  Sits between the pipeline and slow_dmem:

      pipeline  <-- req/we/addr/wdata/rdata/ready -->  dcache
      dcache    <-- mem_req/mem_we/.../mem_ready  -->  slow_dmem

  The pipeline side has the same ports as slow_dmem, so the stall logic in
  cpu_pipeline.v does not change: the pipeline just waits for ready.

  Address split (ADDR_W = 16, INDEX_W = 4):

      addr = | tag: addr[15:4] (12 bits) | index: addr[3:0] (4 bits) |

    index picks the one line this address can live in (direct-mapped);
    tag records which of the 4096 addresses sharing that line is there.

  Behaviour:
    - load hit  : valid[index] && tags[index] == tag
                  -> answer from the cache, ready 1 cycle after the request
    - load miss : fetch from slow_dmem, fill the line, then answer
    - store     : write-through, write-no-allocate. Always written to
                  slow_dmem; if the line already holds this address it is
                  updated too, otherwise the line is left alone.
    - CYCLE_ADDR: never cached; always passed through to slow_dmem, so the
                  cycle counter is read fresh every time.

  Timing seen by a program on cpu_pipeline (LATENCY = 10 in slow_dmem),
  measured between two cycle-counter reads around one load:
    miss ~17 cycles, hit ~6 cycles (the rest is counter-read overhead).
*/
module dcache #(
    parameter DATA_W     = 16,
    parameter ADDR_W     = 16,
    parameter INDEX_W    = 4,            // 2^4 = 16 lines
    parameter CYCLE_ADDR = 16'hFFF0
)(
    input  wire              clk,
    input  wire              rst,

    // ---- pipeline side (same ports as slow_dmem) ----
    input  wire              req,        // LOAD/STORE in MEM, held until ready
    input  wire              we,         // 1 = store, 0 = load
    input  wire [ADDR_W-1:0] addr,
    input  wire [DATA_W-1:0] wdata,
    output reg  [DATA_W-1:0] rdata,
    output reg               ready,      // one-cycle pulse when done

    // ---- memory side (connects to slow_dmem) ----
    output reg               mem_req,
    output reg               mem_we,
    output reg  [ADDR_W-1:0] mem_addr,
    output reg  [DATA_W-1:0] mem_wdata,
    input  wire [DATA_W-1:0] mem_rdata,
    input  wire              mem_ready
);
    localparam LINES = 1 << INDEX_W;
    localparam TAG_W = ADDR_W - INDEX_W;

    // ---------------- storage: one entry per line ----------------
    reg              valid [0:LINES-1];  // does this line hold anything?
    reg [TAG_W-1:0]  tags  [0:LINES-1];  // which address it holds
    reg [DATA_W-1:0] data  [0:LINES-1];  // the cached word

    // ---------------- address split and hit check ----------------
    wire [INDEX_W-1:0] index    = addr[INDEX_W-1:0];
    wire [TAG_W-1:0]   tag      = addr[ADDR_W-1:INDEX_W];
    wire               uncached = (addr == CYCLE_ADDR);
    wire               hit      = valid[index] && (tags[index] == tag) && !uncached;

    // ---------------- state machine ----------------
    // IDLE : waiting for a request from the pipeline
    // WAIT : request passed to slow_dmem, waiting for mem_ready
    localparam IDLE = 1'b0, WAIT = 1'b1;
    reg     state;
    integer i;

    always @(posedge clk) begin
        if (rst) begin
            state     <= IDLE;
            ready     <= 1'b0;
            rdata     <= {DATA_W{1'b0}};
            mem_req   <= 1'b0;
            mem_we    <= 1'b0;
            mem_addr  <= {ADDR_W{1'b0}};
            mem_wdata <= {DATA_W{1'b0}};
            for (i = 0; i < LINES; i = i + 1)
                valid[i] <= 1'b0;           // empty cache: nothing is a hit
        end else begin
            ready <= 1'b0;                  // default: one-cycle pulse

            case (state)
            // ------------------------------------------------------------
            IDLE: if (req && !ready) begin
                // (!ready: in the cycle we answer, the same request is
                //  still on the wires; don't start it a second time)
                if (!we && hit) begin
                    // load hit: answer straight from the cache
                    rdata <= data[index];
                    ready <= 1'b1;
                end else begin
                    // load miss, any store, or the cycle counter:
                    // hand the request to slow_dmem and wait
                    mem_req   <= 1'b1;
                    mem_we    <= we;
                    mem_addr  <= addr;
                    mem_wdata <= wdata;
                    state     <= WAIT;
                end
            end

            // ------------------------------------------------------------
            WAIT: if (mem_ready) begin
                mem_req <= 1'b0;            // slow_dmem is done

                if (!we) begin
                    // load: pass the data on to the pipeline
                    rdata <= mem_rdata;
                    if (!uncached) begin
                        // fill the line so the next load of addr hits.
                        // Whatever was in this line before is evicted.
                        valid[index] <= 1'b1;
                        tags[index]  <= tag;
                        data[index]  <= mem_rdata;
                    end
                end else if (hit) begin
                    // store to an address the cache holds: keep it in sync
                    data[index] <= wdata;
                end
                // store miss: memory was written, the line is left alone

                ready <= 1'b1;
                state <= IDLE;
            end
            endcase
        end
    end

    // ---------------- statistics (simulation only) ----------------
    // Read them from a testbench as dut.dc0.hits / dut.dc0.misses.
    // Left out of synthesis (Yosys defines SYNTHESIS), so the chip flow
    // does not build two 32-bit counters.
`ifndef SYNTHESIS
    integer hits   = 0;
    integer misses = 0;
    always @(posedge clk)
        if (!rst && state == IDLE && req && !ready && !we && !uncached) begin
            if (hit) hits   <= hits + 1;
            else     misses <= misses + 1;
        end
`endif
endmodule
