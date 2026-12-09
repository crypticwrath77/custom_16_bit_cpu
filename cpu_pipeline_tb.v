
module cpu_pipeline_tb;

    reg clk, reset;
    integer errors;

    cpu_pipeline dut (
        .clk(clk),
        .reset(reset)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("pipeline.vcd");
        $dumpvars(0, cpu_pipeline_tb);

        errors = 0;
        reset = 1;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        // Allow the program to execute.
        repeat (25) @(posedge clk);
        #2;

        $display("\n===== PIPELINE FINAL STATE =====");

        $display("R1 = %0d", dut.rf0.registers[1]);
        $display("R2 = %0d", dut.rf0.registers[2]);
        $display("R3 = %0d", dut.rf0.registers[3]);
        $display("R4 = %0d", dut.rf0.registers[4]);
        $display("MEM[10] = %0d", dut.dmem0.mem[10]);

        if (dut.rf0.registers[1] !== 16'd10) begin
            $display("FAIL: R1");
            errors = errors + 1;
        end

        if (dut.rf0.registers[2] !== 16'd123) begin
            $display("FAIL: R2");
            errors = errors + 1;
        end

        if (dut.rf0.registers[3] !== 16'd123) begin
            $display("FAIL: R3 LOAD");
            errors = errors + 1;
        end

        if (dut.rf0.registers[4] !== 16'd246) begin
            $display("FAIL: R4 ADD");
            errors = errors + 1;
        end

        if (dut.dmem0.mem[10] !== 16'd123) begin
            $display("FAIL: MEM[10]");
            errors = errors + 1;
        end

        if (errors == 0)
            $display("\nPIPELINE TEST: PASS");
        else
            $display("\nPIPELINE TEST: FAIL (%0d errors)", errors);

        $finish;
    end

endmodule

