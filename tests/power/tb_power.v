/*
  tb_power.v - run a program on cpu_pipeline and dump a VCD for power analysis.

  Runs whatever imem loads (out.hex) until HALT, recording every signal in
  the CPU to build/power.vcd. Then:

    python3 scripts/vcd2power.py build/power.vcd -o build/power.csv
    python3 scripts/plot_power.py build/power.csv

  Run from the repo root:
    iverilog -g2012 -s tb_power -o build/power_sim \
        rtl/cpu_pipeline.v tests/power/tb_power.v rtl/alu.v rtl/regfile.v \
        rtl/dcache.v rtl/slow_dmem.v rtl/imem.v
    vvp build/power_sim
*/
`timescale 1ns/1ps
module tb_power;
    reg clk = 1'b0, reset = 1'b1;
    always #5 clk = ~clk;

    cpu_pipeline dut (.clk(clk), .reset(reset));

    // iverilog does not record memory arrays in the VCD by default, so the
    // cache lines (valid/tags/data) are added one by one. Writes into these
    // lines are where cache activity really shows up in power. The #0 makes
    // these run after $dumpfile below, so they go into the same file.
    genvar g;
    generate
        for (g = 0; g < 16; g = g + 1) begin : dump_cache
            initial #0 $dumpvars(0, dut.dc0.valid[g], dut.dc0.tags[g], dut.dc0.data[g]);
        end
    endgenerate

    integer cycles = 0, halt_cycles = 0;
    always @(posedge clk) if (!reset) cycles = cycles + 1;
    always @(posedge clk)
        if (reset || dut.IF_ID_instruction[15:12] != 4'b1011 || dut.stall_mem)
            halt_cycles = 0;
        else
            halt_cycles = halt_cycles + 1;

    initial begin
        $dumpfile("build/power.vcd");
        $dumpvars(0, dut);
        repeat (3) @(posedge clk);
        reset = 1'b0;
        while (halt_cycles < 5 && cycles < 20000) @(posedge clk);
        $display("ran %0d cycles, VCD in build/power.vcd", cycles);
        $finish;
    end
endmodule
