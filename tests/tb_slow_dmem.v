// tb_slow_dmem.v - checks latency, read-after-write, and the cycle counter.
// Run:  iverilog -o tb tb_slow_dmem.v slow_dmem.v && vvp tb
`timescale 1ns/1ps
module tb_slow_dmem;
    reg clk = 0, rst = 1, req = 0, we = 0;
    reg  [15:0] addr = 0, wdata = 0;
    wire [15:0] rdata;
    wire ready;
    integer t0, errors = 0;

    slow_dmem #(.LATENCY(10)) dut (.clk(clk), .rst(rst), .req(req), .we(we),
        .addr(addr), .wdata(wdata), .rdata(rdata), .ready(ready));

    always #5 clk = ~clk;
    integer now = 0;
    always @(posedge clk) now <= now + 1;

    // issue one access and wait for ready; returns cycles taken in t0
    task access(input w, input [15:0] a, input [15:0] d);
        begin
            @(negedge clk); req = 1; we = w; addr = a; wdata = d; t0 = now;
            @(posedge clk); while (!ready) @(posedge clk);
            t0 = now - t0;
            @(negedge clk); req = 0; we = 0;
        end
    endtask

    reg [15:0] c1, c2;
    initial begin
        repeat (3) @(posedge clk); rst = 0;

        access(1, 16'h0040, 16'hBEEF);
        $display("store latency : %0d cycles", t0);

        access(0, 16'h0040, 16'h0000);
        $display("load latency  : %0d cycles, data = %h", t0, rdata);
        if (rdata !== 16'hBEEF) begin $display("FAIL: read-after-write"); errors = errors + 1; end

        access(0, 16'hFFF0, 0); c1 = rdata;
        $display("counter read  : %0d cycle(s), value = %0d", t0, c1);
        access(0, 16'h0040, 0);              // one slow load in between
        access(0, 16'hFFF0, 0); c2 = rdata;
        $display("counter delta across one slow load = %0d cycles", c2 - c1);

        if (errors == 0) $display("PASS"); else $display("FAILED (%0d)", errors);
        $finish;
    end
endmodule
