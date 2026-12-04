
`timescale 1ns/1ps

module tb_reset_halt;

    reg clk;
    reg reset;

    wire [15:0] debug_pc;
    wire [15:0] debug_instruction;
    wire [15:0] debug_alu_result;
    wire [15:0] debug_register_data;

    integer cycles;
    integer halt_cycles;

    cpu dut (
        .clk(clk),
        .reset(reset),
        .debug_pc(debug_pc),
        .debug_instruction(debug_instruction),
        .debug_alu_result(debug_alu_result),
        .debug_register_data(debug_register_data)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        $dumpfile("build/reset_halt.vcd");
        $dumpvars(0, tb_reset_halt);

        $display("-----------------------------------");
        $display("    RESET AND HALT VERIFICATION");
        $display("-----------------------------------");

        reset = 1;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        // Wait until the CPU reaches the LOAD instruction
        wait (debug_pc == 16'd3 && dut.load_pending == 1'b0);

        // Allow the first LOAD clock edge to occur
        @(posedge clk);
        #1;

        if (dut.load_pending !== 1'b1)
            $fatal(1, "FAIL: LOAD did not enter pending state");

        $display("PASS: LOAD entered pending state");

        // Assert reset while LOAD is pending
        reset = 1;

        @(posedge clk);
        #1;

        if (debug_pc !== 16'd0)
            $fatal(1, "FAIL: Reset did not clear PC");

        if (dut.load_pending !== 1'b0)
            $fatal(1, "FAIL: Reset did not clear load_pending");

        if (dut.rf0.registers[3] !== 16'd0)
            $fatal(1, "FAIL: Interrupted LOAD incorrectly wrote R3");

        $display("PASS: Reset clears PC");
        $display("PASS: Reset clears pending LOAD");
        $display("PASS: Interrupted LOAD did not write R3");

        // Release reset and restart the program
        #1 reset = 0;

        // Wait for HALT
        for (cycles = 0; cycles < 30; cycles = cycles + 1) begin

            @(posedge clk);
            #1;

            $display(
                "Cycle=%0d | PC=%0d | Instruction=%h | LoadPending=%b",
                cycles,
                debug_pc,
                debug_instruction,
                dut.load_pending
            );

            if (debug_pc == 16'd5 &&
                debug_instruction == 16'hB000) begin

                // Verify R0 protection
                if (dut.rf0.registers[0] !== 16'd0)
                    $fatal(1, "FAIL: R0 was modified");

                $display("PASS: R0 remains zero");

                // Verify successful execution after reset
                if (dut.rf0.registers[1] !== 16'd10)
                    $fatal(1, "FAIL: R1 expected 10");

                if (dut.rf0.registers[2] !== 16'd123)
                    $fatal(1, "FAIL: R2 expected 123");

                if (dut.rf0.registers[3] !== 16'd123)
                    $fatal(1, "FAIL: R3 expected 123");

                $display("PASS: Program executes correctly after reset");

                // Check HALT stability over five clock cycles
                for (halt_cycles = 0;
                     halt_cycles < 5;
                     halt_cycles = halt_cycles + 1) begin

                    @(posedge clk);
                    #1;

                    if (debug_pc !== 16'd5)
                        $fatal(1, "FAIL: HALT PC changed");

                end

                $display("PASS: HALT stable for five clock cycles");

                $display("-----------------------------------");
                $display("  ALL RESET/HALT TESTS PASSED");
                $display("-----------------------------------");

                $display("R0 = %0d", dut.rf0.registers[0]);
                $display("R1 = %0d", dut.rf0.registers[1]);
                $display("R2 = %0d", dut.rf0.registers[2]);
                $display("R3 = %0d", dut.rf0.registers[3]);

                $display("-----------------------------------");

                $finish;
            end

        end

        $fatal(1, "FAIL: CPU did not reach HALT");

    end

endmodule

