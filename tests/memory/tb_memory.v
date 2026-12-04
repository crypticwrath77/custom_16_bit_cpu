
`timescale 1ns/1ps

module tb_memory;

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

        $dumpfile("build/memory.vcd");
        $dumpvars(0, tb_memory);

        $display("-----------------------------------");
        $display("       MEMORY VERIFICATION");
        $display("-----------------------------------");

        reset = 1;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        for (cycles = 0; cycles < 40; cycles = cycles + 1) begin

            @(posedge clk);
            #1;

            $display(
                "Cycle=%0d | PC=%0d | Instruction=%h | ALU=%0d | MemoryData=%0d | LoadPending=%b",
                cycles,
                debug_pc,
                debug_instruction,
                debug_alu_result,
                dut.mem_read_data,
                dut.load_pending
            );

            if (debug_pc == 16'd9 &&
                debug_instruction == 16'hB000) begin

                // Execute HALT
                @(posedge clk);
                #1;

                if (debug_pc !== 16'd9)
                    $fatal(1, "FAIL: HALT did not hold PC");

                $display("PASS: HALT");

                // Check register values
                if (dut.rf0.registers[1] !== 16'd10)
                    $fatal(1, "FAIL: R1 expected 10");

                if (dut.rf0.registers[2] !== 16'd123)
                    $fatal(1, "FAIL: R2 expected 123");

                if (dut.rf0.registers[3] !== 16'd20)
                    $fatal(1, "FAIL: R3 expected 20");

                if (dut.rf0.registers[4] !== 16'd200)
                    $fatal(1, "FAIL: R4 expected 200");

                $display("PASS: Register initialization");

                // Check STORE operations
                if (dut.data_memory.mem[10] !== 16'd123)
                    $fatal(1, "FAIL: Memory[10] expected 123, got %0d",
                           dut.data_memory.mem[10]);

                if (dut.data_memory.mem[20] !== 16'd200)
                    $fatal(1, "FAIL: Memory[20] expected 200, got %0d",
                           dut.data_memory.mem[20]);

                $display("PASS: STORE to address 10");
                $display("PASS: STORE to address 20");

                // Check LOAD operations
                if (dut.rf0.registers[5] !== 16'd123)
                    $fatal(1, "FAIL: R5 expected 123, got %0d",
                           dut.rf0.registers[5]);

                if (dut.rf0.registers[6] !== 16'd200)
                    $fatal(1, "FAIL: R6 expected 200, got %0d",
                           dut.rf0.registers[6]);

                if (dut.rf0.registers[7] !== 16'd123)
                    $fatal(1, "FAIL: R7 expected 123, got %0d",
                           dut.rf0.registers[7]);

                $display("PASS: LOAD from address 10");
                $display("PASS: LOAD from address 20");
                $display("PASS: Consecutive LOAD operations");
                $display("PASS: Repeated LOAD from address 10");

                $display("-----------------------------------");
                $display("     ALL MEMORY TESTS PASSED");
                $display("-----------------------------------");

                $display("Memory[10] = %0d",
                         dut.data_memory.mem[10]);

                $display("Memory[20] = %0d",
                         dut.data_memory.mem[20]);

                $display("R5 = %0d", dut.rf0.registers[5]);
                $display("R6 = %0d", dut.rf0.registers[6]);
                $display("R7 = %0d", dut.rf0.registers[7]);

                $finish;
            end
        end

        $fatal(1, "FAIL: CPU did not reach HALT");

    end

endmodule

