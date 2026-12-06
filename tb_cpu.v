
`timescale 1ns/1ps

module tb_cpu;

    reg clk;
    reg reset;

    wire [15:0] debug_pc;
    wire [15:0] debug_instruction;
    wire [15:0] debug_alu_result;
    wire [15:0] debug_register_data;

    integer cycles;

    // CPU under test
	wire [15:0] instruction;
	wire [15:0] instruction_address;

	imem instruction_memory (
	    .addr(instruction_address[7:0]),
	    .instruction(instruction)
	);

	cpu dut (
	    .clk(clk),
	    .reset(reset),
	    .instruction(instruction),
	    .instruction_address(instruction_address),
	    .debug_pc(debug_pc),
	    .debug_instruction(debug_instruction),
	    .debug_alu_result(debug_alu_result),
	    .debug_register_data(debug_register_data)
	);
    // 10 ns clock period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        $dumpfile("build/cpu_test.vcd");
        $dumpvars(0, tb_cpu);

        $display("-----------------------------------");
        $display("       16-BIT CPU TEST");
        $display("-----------------------------------");

        reset = 1;

        // Keep CPU in reset for two clock cycles
        repeat (2) @(posedge clk);

        #1 reset = 0;

        // Wait for HALT, with a timeout
        for (cycles = 0; cycles < 30; cycles = cycles + 1) begin

            @(posedge clk);
            #1;

            $display(
                "Cycle=%0d | PC=%0d | Instruction=%h | ALU=%0d | WriteData=%0d",
                cycles,
                debug_pc,
                debug_instruction,
                debug_alu_result,
                debug_register_data
            );

            // Detect HALT instruction
            if (debug_pc == 16'd5 &&
                debug_instruction == 16'hB000) begin

                // Allow HALT to execute on the next clock edge
                @(posedge clk);
                #1;

                if (debug_pc !== 16'd5)
                    $fatal(1, "FAIL: HALT did not hold the PC");

                $display("PASS: HALT holds PC at address 5");

                $display("\nChecking results...");

                // Check register R1
                if (dut.rf0.registers[1] !== 16'd10)
                    $fatal(1, "FAIL: R1 expected 10, got %0d",
                           dut.rf0.registers[1]);

                // Check register R2
                if (dut.rf0.registers[2] !== 16'd123)
                    $fatal(1, "FAIL: R2 expected 123, got %0d",
                           dut.rf0.registers[2]);

                // Check data memory
                if (dut.data_memory.mem[10] !== 16'd123)
                    $fatal(1, "FAIL: Memory[10] expected 123, got %0d",
                           dut.data_memory.mem[10]);

                // Check LOAD result
                if (dut.rf0.registers[3] !== 16'd123)
                    $fatal(1, "FAIL: R3 expected 123, got %0d",
                           dut.rf0.registers[3]);

                // Check ADD result
                if (dut.rf0.registers[4] !== 16'd246)
                    $fatal(1, "FAIL: R4 expected 246, got %0d",
                           dut.rf0.registers[4]);

                $display("\n-----------------------------------");
                $display("          ALL TESTS PASSED");
                $display("-----------------------------------");
                $display("R1       = %0d", dut.rf0.registers[1]);
                $display("R2       = %0d", dut.rf0.registers[2]);
                $display("Memory10 = %0d", dut.data_memory.mem[10]);
                $display("R3       = %0d", dut.rf0.registers[3]);
                $display("R4       = %0d", dut.rf0.registers[4]);
                $display("-----------------------------------");

                $finish;
            end

        end

        $fatal(1, "FAIL: CPU did not reach HALT within 30 cycles");

    end

endmodule
