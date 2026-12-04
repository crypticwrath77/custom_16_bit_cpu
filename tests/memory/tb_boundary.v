
`timescale 1ns/1ps

module tb_boundary;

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

        $dumpfile("build/boundary.vcd");
        $dumpvars(0, tb_boundary);

        $display("-----------------------------------");
        $display("    MEMORY BOUNDARY TEST");
        $display("-----------------------------------");

        reset = 1;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        for (cycles = 0; cycles < 30; cycles = cycles + 1) begin

            @(posedge clk);
            #1;

            $display(
                "Cycle=%0d | PC=%0d | Instruction=%h | ALU=%0d",
                cycles,
                debug_pc,
                debug_instruction,
                debug_alu_result
            );

            if (debug_pc == 16'd8 &&
                debug_instruction == 16'hB000) begin

                // Execute HALT
                @(posedge clk);
                #1;

                if (debug_pc !== 16'd8)
                    $fatal(1, "FAIL: HALT did not hold PC");

                // Check register initialization
                if (dut.rf0.registers[1] !== 16'd0)
                    $fatal(1, "FAIL: R1 expected 0");

                if (dut.rf0.registers[2] !== 16'd123)
                    $fatal(1, "FAIL: R2 expected 123");

                if (dut.rf0.registers[3] !== 16'd255)
                    $fatal(1, "FAIL: R3 expected 255");

                if (dut.rf0.registers[4] !== 16'd200)
                    $fatal(1, "FAIL: R4 expected 200");

                // Check memory boundaries
                if (dut.data_memory.mem[0] !== 16'd123)
                    $fatal(1, "FAIL: Memory[0] expected 123, got %0d",
                           dut.data_memory.mem[0]);

                if (dut.data_memory.mem[255] !== 16'd200)
                    $fatal(1, "FAIL: Memory[255] expected 200, got %0d",
                           dut.data_memory.mem[255]);

                $display("PASS: STORE to address 0");
                $display("PASS: STORE to address 255");

                // Check loaded values
                if (dut.rf0.registers[5] !== 16'd123)
                    $fatal(1, "FAIL: LOAD from address 0");

                if (dut.rf0.registers[6] !== 16'd200)
                    $fatal(1, "FAIL: LOAD from address 255");

                $display("PASS: LOAD from address 0");
                $display("PASS: LOAD from address 255");
                $display("PASS: HALT");

                $display("-----------------------------------");
                $display(" ALL BOUNDARY TESTS PASSED");
                $display("-----------------------------------");

                $display("Memory[0]   = %0d",
                         dut.data_memory.mem[0]);

                $display("Memory[255] = %0d",
                         dut.data_memory.mem[255]);

                $display("R5 = %0d", dut.rf0.registers[5]);
                $display("R6 = %0d", dut.rf0.registers[6]);

                $finish;
            end

        end

        $fatal(1, "FAIL: CPU did not reach HALT");

    end

endmodule

