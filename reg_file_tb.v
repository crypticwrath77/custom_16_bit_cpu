module regfile_tb;
   reg clk;
   reg write_enable;
   reg [2:0] rs1, rs2, rd;
   reg [15:0] write_data;
   wire [15:0] read1, read2;

   regfile dut (
               .clk(clk),
               .write_enable(write_enable),
               .rs1(rs1),
               .rs2(rs2),
               .rd(rd),
               .write_data(write_data),
               .read1(read1),
               .read2(read2)
               );
   initial clk = 0;
   always #5 clk = ~clk;

   initial begin
      $dumpfile("regfile.vcd");
      $dumpvars(0, regfile_tb);

      write_enable = 0;
      rs1 = 0;
      rs2 = 0;
      rd = 0;
      write_data = 0;
      #2;

      rd = 3'd1;
      write_data = 16'd42;
      write_enable = 1;
      @(posedge clk);
      #1;
      rs1 = 3'd1;
      $display("r1 = %0d", read1);

      rd = 3'd2;
      write_data = 16'd100;
      write_enable = 1;
      @(posedge clk);
      #1;
      rs2 = 3'd2;
      $display("r2 = %0d", read2);

      #30
        $finish;
    end

endmodule
