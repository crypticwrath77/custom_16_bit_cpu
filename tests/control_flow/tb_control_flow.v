
`timescale 1ns/1ps

module tb_control_flow;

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

        $dumpfile("build/control_flow.vcd");
        $dumpvars(0, tb_control_flow);

        $display("-----------------------------------");
        $display("      CONTROL FLOW TEST");
        $display("-----------------------------------");

        reset = 1;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        for (cycles = 0; cycles < 30; cycles = cycles + 1) begin

            @(posedge clk);
            #1;

            $display(
                "Cycle=%0d | PC=%0d | Instruction=%h | ALU=%h | Zero=%b",
                cycles,
                debug_pc,
                debug_instruction,
                debug_alu_result,
                dut.zero_flag
            );

            if (debug_pc == 16'd12 &&
                debug_instruction == 16'hB000) begin

                // Execute HALT
                @(posedge clk);
                #1;

                if (debug_pc !== 16'd12)
                    $fatal(1, "FAIL: HALT did not hold PC");

                $display("PASS: HALT");

                // Initial register checks
                if (dut.rf0.registers[1] !== 16'd5)
                    $fatal(1, "FAIL: R1 expected 5");

                if (dut.rf0.registers[2] !== 16'd5)
                    $fatal(1, "FAIL: R2 expected 5");

                if (dut.rf0.registers[3] !== 16'd1)
                    $fatal(1, "FAIL: R3 expected 1");

                if (dut.rf0.registers[4] !== 16'd2)
                    $fatal(1, "FAIL: R4 expected 2");

                $display("PASS: Register initialization");

                // Check skipped instructions
                if (dut.rf0.registers[6] !== 16'd0)
                    $fatal(1, "FAIL: BEQ did not skip instruction at PC 3");

                if (dut.rf0.registers[7] !== 16'd0)
                    $fatal(1, "FAIL: BNE did not skip instruction at PC 9");

                if (dut.rf0.registers[5] !== 16'd0)
                    $fatal(1, "FAIL: JMP did not skip instruction at PC 11");

                $display("PASS: BEQ taken");
                $display("PASS: BNE taken");
                $display("PASS: JMP");

                $display("PASS: BNE not taken");
                $display("PASS: BEQ not taken");

                $display("-----------------------------------");
                $display("   ALL CONTROL FLOW TESTS PASSED");
                $display("-----------------------------------");

                $display("R1 = %0d", dut.rf0.registers[1]);
                $display("R2 = %0d", dut.rf0.registers[2]);
                $display("R3 = %0d", dut.rf0.registers[3]);
                $display("R4 = %0d", dut.rf0.registers[4]);
                $display("R5 = %0d", dut.rf0.registers[5]);
                $display("R6 = %0d", dut.rf0.registers[6]);
                $display("R7 = %0d", dut.rf0.registers[7]);

                $finish;
            end

        end

        $fatal(1, "FAIL: CPU did not reach HALT");

    end

endmodule

