/*
  tb_prime_probe.v - run the Prime+Probe program and save the probe times.

  Expects imem.v to have loaded the program from prime_probe.py (out.hex).
  After HALT it reads results[i] = mem[0xC0 + i] from slow_dmem (dmem0)
  and writes build/probe.csv:

      line,cycles
      0,6
      ...

  The slowest line is the attacker's guess for the secret.

  Run from the repo root:
    python3 scripts/prime_probe.py --secret 11 > out.hex
    iverilog -g2012 -s tb_prime_probe -o build/prime_probe \
        rtl/cpu_pipeline.v tests/attack/tb_prime_probe.v rtl/alu.v \
        rtl/regfile.v rtl/dcache.v rtl/slow_dmem.v rtl/imem.v
    vvp build/prime_probe
*/
`timescale 1ns/1ps
module tb_prime_probe;
    reg clk = 1'b0, reset = 1'b1;
    always #5 clk = ~clk;

    cpu_pipeline dut (.clk(clk), .reset(reset));

    integer i, f, cycles = 0, halt_cycles = 0, guess, slowest, t;

    always @(posedge clk) if (!reset) cycles = cycles + 1;

    // HALT settled in ID with no memory access in flight
    always @(posedge clk)
        if (reset || dut.IF_ID_instruction[15:12] != 4'b1011 || dut.stall_mem)
            halt_cycles = 0;
        else
            halt_cycles = halt_cycles + 1;

    initial begin
        repeat (3) @(posedge clk);
        reset = 1'b0;
        while (halt_cycles < 20 && cycles < 20000) @(posedge clk);
        if (halt_cycles < 20) begin
            $display("TIMEOUT: program did not reach HALT");
            $finish;
        end

        f = $fopen("build/probe.csv", "w");
        $fdisplay(f, "line,cycles");
        slowest = -1; guess = -1;
        $display("");
        $display(" line | probe time (cycles)");
        $display("------+--------------------");
        for (i = 0; i < 16; i = i + 1) begin
            t = dut.dmem0.mem[8'hC0 + i];
            $fdisplay(f, "%0d,%0d", i, t);
            $display("  %2d  | %3d %s", i, t, (t > 10) ? "<-- slow (miss)" : "");
            if (t > slowest) begin slowest = t; guess = i; end
        end
        $fclose(f);
        $display("------+--------------------");
        $display(" attacker's guess for the secret: %0d", guess);
        $display(" cache stats: %0d hits, %0d misses", dut.dc0.hits, dut.dc0.misses);
        $display(" saved build/probe.csv");
        $finish;
    end
endmodule
