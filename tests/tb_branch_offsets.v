
`timescale 1ns/1ps

module tb_branch_offsets;

    reg clk = 0;
    reg reset = 1;

    wire [15:0] instruction;
    wire [15:0] instruction_address;

    wire [15:0] debug_pc;
    wire [15:0] debug_instruction;
    wire [15:0] debug_alu_result;
    wire [15:0] debug_register_data;

    integer i;

    // External instruction memory
    imem instruction_memory (
        .addr(instruction_address[7:0]),
        .instruction(instruction)
    );

    // CPU under test
    cpu uut (
        .clk(clk),
        .reset(reset),
        .instruction(instruction),
        .instruction_address(instruction_address),
        .debug_pc(debug_pc),
        .debug_instruction(debug_instruction),
        .debug_alu_result(debug_alu_result),
        .debug_register_data(debug_register_data)
    );

    always #5 clk = ~clk;

    // Reset and prepare a test.
    task prepare_test;
        input [15:0] start_pc;
        input [15:0] instruction_word;
        begin
            @(negedge clk);
            reset = 1;

            @(posedge clk);
            #1;

            // Install instruction at starting address.
            instruction_memory.mem[start_pc[7:0]] = instruction_word;

            @(negedge clk);
            reset = 0;
            uut.pc = start_pc;
        end
    endtask

    // Check expected PC after one branch execution.
    task check_branch;
        input [15:0] expected_pc;
        input [8*40:1] test_name;
        begin
            @(posedge clk);
            #1;

            if (debug_pc !== expected_pc)
                $fatal(1,
                    "FAIL: %0s expected PC=%0d, got %0d",
                    test_name, expected_pc, debug_pc);

            $display("PASS: %0s | PC=%0d",
                     test_name, debug_pc);
        end
    endtask

    initial begin

        // Initialize instruction memory.
        for (i = 0; i < 256; i = i + 1)
            instruction_memory.mem[i] = 16'h0000;

        // R0 and R0 are always equal.

        // BEQ R0, R0, +5
        prepare_test(16'd20, 16'h9005);
        check_branch(16'd25, "Positive offset +5");

        // BEQ R0, R0, -5
        // Six-bit two's complement of -5 = 111011
        prepare_test(16'd20, 16'h903B);
        check_branch(16'd15, "Negative offset -5");

        // BEQ R0, R0, 0
        prepare_test(16'd20, 16'h9000);
        check_branch(16'd20, "Zero offset");

        // BEQ R0, R0, +31
        prepare_test(16'd20, 16'h901F);
        check_branch(16'd51, "Maximum positive offset");

        // BEQ R0, R0, -32
        // Six-bit representation = 100000
        prepare_test(16'd40, 16'h9020);
        check_branch(16'd8, "Maximum negative offset");

        // BEQ R0, R0, -5 from PC=2
        // 2 - 5 = 65533 (16-bit wraparound)
        prepare_test(16'd2, 16'h903B);

        check_branch(16'd65533, "Negative PC underflow");

        // Fault should latch on the following clock.
        @(posedge clk);
        #1;

        if (uut.pc_fault !== 1'b1)
            $fatal(1, "FAIL: Negative PC underflow did not trigger fault");

        $display("PASS: Negative PC underflow triggers fault");

        $display("-----------------------------------");
        $display("BRANCH OFFSET TESTS PASSED");
        $display("-----------------------------------");

        $finish;

    end

endmodule

