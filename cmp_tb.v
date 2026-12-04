module cmp_tb;
    reg clk = 0, reset = 1;
    always #5 clk = ~clk;

    cpu          sc (.clk(clk), .reset(reset));
    cpu_pipeline pl (.clk(clk), .reset(reset));

    integer i, errors;
    initial begin
        $dumpfile("cmp.vcd");
        $dumpvars(0, cmp_tb);

        @(posedge clk); #1;
        @(posedge clk); #1;
        reset = 0;

        repeat (300) @(posedge clk);   // program must end in HALT
        #1;

        errors = 0;
        for (i = 1; i < 8; i = i + 1)
            if (sc.rf0.registers[i] !== pl.rf0.registers[i]) begin
                $display("FAIL R%0d: single=%0d pipeline=%0d",
                         i, sc.rf0.registers[i], pl.rf0.registers[i]);
                errors = errors + 1;
            end
        for (i = 0; i < 256; i = i + 1)
            if (sc.dmem0.mem[i] !== pl.dmem0.mem[i]) begin
                $display("FAIL dmem[%0d]: single=%0d pipeline=%0d",
                         i, sc.dmem0.mem[i], pl.dmem0.mem[i]);
                errors = errors + 1;
            end
       $display("dmem[7]: single=%0d pipeline=%0d", sc.dmem0.mem[7], pl.dmem0.mem[7]);
        if (errors == 0) $display("PASS");
        $finish;
    end
endmodule
