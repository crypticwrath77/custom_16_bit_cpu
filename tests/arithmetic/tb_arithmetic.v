
`timescale 1ns/1ps

module tb_arithmetic;

    reg clk;
    reg reset;

    wire [15:0] debug_pc;
    wire [15:0] debug_instruction;
    wire [15:0] debug_alu_result;
    wire [15:0] debug_register_data;

    integer cycles;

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

        $dumpfile("build/arithmetic.vcd");
        $dumpvars(0, tb_arithmetic);

        $display("-----------------------------------");
        $display("       ARITHMETIC TEST");
        $display("-----------------------------------");

        reset = 1;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        for (cycles = 0; cycles < 20; cycles = cycles + 1) begin

            @(posedge clk);
            #1;

            $display(
                "Cycle=%0d | PC=%0d | Instruction=%h | ALU=%0d",
                cycles,
                debug_pc,
                debug_instruction,
                debug_alu_result
            );

            if (debug_pc == 16'd4 &&
                debug_instruction == 16'hB000) begin

                // Execute HALT
                @(posedge clk);
                #1;

                if (debug_pc !== 16'd4)
                    $fatal(1, "FAIL: HALT did not hold PC");

                $display("PASS: HALT");

                // Check initial values
                if (dut.rf0.registers[1] !== 16'd20)
                    $fatal(1, "FAIL: R1 expected 20, got %0d",
                           dut.rf0.registers[1]);

                if (dut.rf0.registers[2] !== 16'd7)
                    $fatal(1, "FAIL: R2 expected 7, got %0d",
                           dut.rf0.registers[2]);

                // Check subtraction
                if (dut.rf0.registers[3] !== 16'd13)
                    $fatal(1, "FAIL: SUB expected 13, got %0d",
                           dut.rf0.registers[3]);

                $display("PASS: SUB (20 - 7 = 13)");

                // Check multiplication
                if (dut.rf0.registers[4] !== 16'd140)
                    $fatal(1, "FAIL: MUL expected 140, got %0d",
                           dut.rf0.registers[4]);

                $display("PASS: MUL (20 * 7 = 140)");

                $display("-----------------------------------");
                $display("    ALL ARITHMETIC TESTS PASSED");
                $display("-----------------------------------");

                $display("R1 = %0d", dut.rf0.registers[1]);
                $display("R2 = %0d", dut.rf0.registers[2]);
                $display("R3 = %0d", dut.rf0.registers[3]);
                $display("R4 = %0d", dut.rf0.registers[4]);

                $finish;
            end
        end

        $fatal(1, "FAIL: CPU did not reach HALT");

    end

endmodule

