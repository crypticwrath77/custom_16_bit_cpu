/* 
 the main use of this file is to simulate the side channel attacks on actual cpu
 
 side channel attacks comes into play when there is a difference between the load using a cache vs from a dmem 
 but using the same modules for both cache and a dmem might not really be the best way to perform this and therefore we need a seperate module which is a bit slower than the cache of the cpu
*/

module slow_dmem
  #(
     parameter DATA_W = 16,
     parameter ADDR_W = 16,
     parameter IDX_W = 10,
     parameter LATENCY = 10,
     parameter CYCLE_ADDR = 16'hFFF0
    )(
       input wire	       clk,
       input wire	       rst,
       input wire	       req,
       input wire	       we,
       input wire [ADDR_W-1:0] addr,
       input wire [ADDR_W-1:0] wdata,
       output reg [DATA_W-1:0] rdata,
       output reg	       ready
      );
   reg [DATA_W-1:0] mem[0:(1<<IDX_W)-1]; // mem init
   reg [31:0]	    cycles;

   // cycle counter
   always @(posedge clk) begin
      if (rst) cycles <= 32'd0;
      else cycles <= cycles + 32'd1;
   end

   reg busy;
   reg [7:0] count;

   wire	     read_from_there = (addr==CYCLE_ADDR) && !we;

   always @(posedge clk) begin
      if (rst) begin
	 busy  <= 1'b0;
	 count <= 8'd0;
	 ready <= 1'b0;
	 rdata <= {DATA_W{1'b0}};
      end else begin
	 ready <= 1'b0;                       // default: one-cycle pulse
	 if (!busy && req && !ready) begin
	    if (read_from_there) begin
	       rdata <= cycles[DATA_W-1:0]; // fast path: 1 cycle
	       ready <= 1'b1;
	    end else begin
	       busy  <= 1'b1;               // start a slow access
	       count <= LATENCY - 1;
	    end
	 end else if (busy) begin
	    if (count == 8'd1) begin
	       if (we) mem[addr[IDX_W-1:0]] <= wdata;
	       else    rdata <= mem[addr[IDX_W-1:0]];
	       ready <= 1'b1;
	       busy  <= 1'b0;
	    end
	    count <= count - 8'd1;
	 end
      end // else: !if(rst)
   end // always @ (posedge clk)
endmodule // slow_dmem

/*
 notes:
 so what is the use of a cycle counter? basically as the name says its something that counts the number of cycles taken for a set of instructions to be completed. its a way to benchmark something. now whatever we are using is a memory mapped i/o and the address at which the value of this counter is being placed is at the position 0xFFF0 
 */
