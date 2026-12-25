/*
 this is for the cache 
 
 its a simple and straight forward implementation which would first split the addr into a label and a tag 
 and after doing that it would check if they are in the same tag or not 

 */

module dcache 
#(
   parameter DATA_W = 16,
   parameter ADDR_W = 16,
   parameter INDEX_W = 4,
   parameter CYCLE_ADDR = 16'hFF0
)(
   input wire		   clk,
   input wire		   rst,
   input wire		   req,
   input wire		   we,
   input wire [ADDR_W-1:0] addr,
   output reg [DATA_W-1:0] wdata,
   output reg		   ready,

   output reg		   mem_req,
   output reg		   mem_we,
   output reg [ADDR_W-1:0] mem_addr,
   output reg [DATA_W-1:0] mem_wdata,
   input wire [DATA_W-1:0] mem_rdata,
   input wire mem_ready
  );
   localparam LINES = 1 << INDEX_W;
   localparam TAG_W = ADDR_W-INDEX_W;
   
