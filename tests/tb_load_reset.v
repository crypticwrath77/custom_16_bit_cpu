
`timescale 1ns/1ps

module tb_load_reset;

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

    initial begin

        // --------------------------------------------
        // INITIALIZE MEMORIES AND REGISTERS
        // --------------------------------------------

        for (i = 0; i < 256; i = i + 1)
            instruction_memory.mem[i] = 16'h0000;

        uut.rf0.registers[1] = 16'd10;
        uut.rf0.registers[2] = 16'hAAAA;
        uut.rf0.registers[3] = 16'hBBBB;

        uut.data_memory.mem[10] = 16'h1234;
        uut.data_memory.mem[20] = 16'h5678;

        // LOAD R2, [R1 + R0]
        // R1 = 10
        // Expected loaded value = 1234
        instruction_memory.mem[0] = 16'h6440;

        // LOAD R3, [R1 + R0]
        instruction_memory.mem[1] = 16'h6640;

        // --------------------------------------------
        // TEST 1: RESET BEFORE LOAD
        // --------------------------------------------

        #12;
        reset = 0;

        if (debug_pc !== 16'd0)
            $fatal(1, "FAIL: Initial reset did not set PC to zero");

        if (uut.load_pending !== 1'b0)
            $fatal(1, "FAIL: LOAD pending unexpectedly active");

        $display("PASS: Reset before LOAD");

        // --------------------------------------------
        // TEST 2: RESET DURING FIRST LOAD CYCLE
        // --------------------------------------------

        @(posedge clk);
        #1;

        if (uut.load_pending !== 1'b1)
            $fatal(1, "FAIL: LOAD did not enter pending state");

        if (debug_pc !== 16'd0)
            $fatal(1, "FAIL: PC moved during first LOAD cycle");

        $display("PASS: LOAD entered pending state");

        // Assert reset before LOAD writeback.
        @(negedge clk);
        reset = 1;

        @(posedge clk);
        #1;

        if (uut.load_pending !== 1'b0)
            $fatal(1, "FAIL: Reset did not clear load_pending");

        if (debug_pc !== 16'd0)
            $fatal(1, "FAIL: Reset did not clear PC");

        if (uut.rf0.registers[2] !== 16'hAAAA)
            $fatal(1, "FAIL: Cancelled LOAD modified R2");

        $display("PASS: Reset cancelled incomplete LOAD");

        // --------------------------------------------
        // TEST 3: EXECUTE LOAD AFTER RESET
        // --------------------------------------------

        @(negedge clk);
        reset = 0;

        // First LOAD cycle.
        @(posedge clk);
        #1;

        if (uut.load_pending !== 1'b1)
            $fatal(1, "FAIL: LOAD did not restart after reset");

        // Second LOAD cycle.
        @(posedge clk);
        #1;

        if (uut.load_pending !== 1'b0)
            $fatal(1, "FAIL: LOAD did not complete");

        if (uut.rf0.registers[2] !== 16'h1234)
            $fatal(1, "FAIL: LOAD after reset returned incorrect data");

        if (debug_pc !== 16'd1)
            $fatal(1, "FAIL: PC did not advance after LOAD");

        $display("PASS: LOAD executes correctly after reset");

        // --------------------------------------------
        // TEST 4: RESET AFTER LOAD COMPLETES
        // --------------------------------------------

        @(negedge clk);
        reset = 1;

        @(posedge clk);
        #1;

        if (uut.rf0.registers[2] !== 16'h1234)
            $fatal(1, "FAIL: Reset incorrectly cleared loaded register");

        if (debug_pc !== 16'd0)
            $fatal(1, "FAIL: Reset did not return PC to zero");

        $display("PASS: Completed LOAD survives reset");

        // --------------------------------------------
        // FINAL RESULT
        // --------------------------------------------

        $display("-----------------------------------");
        $display("LOAD RESET TESTS PASSED");
        $display("R2 = %h", uut.rf0.registers[2]);
        $display("PC = %0d", debug_pc);
        $display("-----------------------------------");

        $finish;

    end

endmodule

