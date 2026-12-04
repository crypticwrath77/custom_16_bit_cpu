
`timescale 1ns/1ps

module tb_logic;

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

        $dumpfile("build/logic.vcd");
        $dumpvars(0, tb_logic);

        $display("-----------------------------------");
        $display("          LOGIC TEST");
        $display("-----------------------------------");

        reset = 1;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        for (cycles = 0; cycles < 20; cycles = cycles + 1) begin

            @(posedge clk);
            #1;

            $display(
                "Cycle=%0d | PC=%0d | Instruction=%h | ALU=%h",
                cycles,
                debug_pc,
                debug_instruction,
                debug_alu_result
            );

            if (debug_pc == 16'd5 &&
                debug_instruction == 16'hB000) begin

                // Execute HALT
                @(posedge clk);
                #1;

                if (debug_pc !== 16'd5)
                    $fatal(1, "FAIL: HALT did not hold PC");

                $display("PASS: HALT");

                // Check R1
                if (dut.rf0.registers[1] !== 16'h000F)
                    $fatal(1, "FAIL: R1 expected 000F, got %h",
                           dut.rf0.registers[1]);

                // Check R2
                if (dut.rf0.registers[2] !== 16'h00F0)
                    $fatal(1, "FAIL: R2 expected 00F0, got %h",
                           dut.rf0.registers[2]);

                // Check NAND
                if (dut.rf0.registers[3] !== 16'hFFFF)
                    $fatal(1, "FAIL: NAND expected FFFF, got %h",
                           dut.rf0.registers[3]);

                $display("PASS: NAND (R1, R2)");

                // Check NOR
                if (dut.rf0.registers[4] !== 16'hFF00)
                    $fatal(1, "FAIL: NOR expected FF00, got %h",
                           dut.rf0.registers[4]);

                $display("PASS: NOR (R1, R2)");

                // Check MOV
                if (dut.rf0.registers[5] !== 16'h000F)
                    $fatal(1, "FAIL: MOV expected 000F, got %h",
                           dut.rf0.registers[5]);

                $display("PASS: MOV (R1 -> R5)");

                $display("-----------------------------------");
                $display("       ALL LOGIC TESTS PASSED");
                $display("-----------------------------------");

                $display("R1 = %h", dut.rf0.registers[1]);
                $display("R2 = %h", dut.rf0.registers[2]);
                $display("R3 = %h", dut.rf0.registers[3]);
                $display("R4 = %h", dut.rf0.registers[4]);
                $display("R5 = %h", dut.rf0.registers[5]);

                $finish;
            end
        end

        $fatal(1, "FAIL: CPU did not reach HALT");

    end

endmodule

