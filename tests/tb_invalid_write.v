
`timescale 1ns/1ps

module tb_invalid_write;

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

    initial begin

        // --------------------------------------------
        // INITIALIZE INSTRUCTION MEMORY
        // --------------------------------------------

        for (i = 0; i < 256; i = i + 1)
            instruction_memory.mem[i] = 16'h0000;

        // Address 255: NOP
        instruction_memory.mem[255] = 16'h0000;

        // --------------------------------------------
        // INITIALIZE REGISTER FILE AND DATA MEMORY
        // --------------------------------------------

        uut.rf0.registers[1] = 16'd10;
        uut.rf0.registers[2] = 16'd123;
        uut.rf0.registers[3] = 16'hBEEF;

        // Memory address 10 contains a sentinel value.
        uut.data_memory.mem[10] = 16'hAAAA;

        // --------------------------------------------
        // RESET CPU
        // --------------------------------------------

        #12;
        reset = 0;

        // Start at the final valid instruction address.
        @(negedge clk);
        uut.pc = 16'd255;

        // Execute NOP at address 255.
        @(posedge clk);
        #1;

        if (debug_pc !== 16'd256)
            $fatal(1, "FAIL: Expected PC=256");

        // Allow invalid-PC fault to latch.
        @(posedge clk);
        #1;

        if (uut.pc_fault !== 1'b1)
            $fatal(1, "FAIL: PC fault not detected");

        $display("PASS: CPU entered invalid-PC fault");

        // --------------------------------------------
        // TEST 1: BLOCK STORE
        // --------------------------------------------

        // STORE R2 -> MEM[R1]
        // R1 = 10, R2 = 123
        // Encoding = 16'h7280

        instruction_memory.mem[0] = 16'h7280;

        #1;

        if (uut.mem_write !== 1'b0)
            $fatal(1, "FAIL: Memory write enable active during fault");

        repeat (2) begin
            @(posedge clk);
            #1;
        end

        if (uut.data_memory.mem[10] !== 16'hAAAA)
            $fatal(1, "FAIL: Data memory modified during invalid-PC fault");

        $display("PASS: STORE blocked during invalid-PC fault");

        // --------------------------------------------
        // TEST 2: BLOCK REGISTER WRITE
        // --------------------------------------------

        // LDI R3, 0x55
        // Encoding = 16'hC655

        instruction_memory.mem[0] = 16'hC655;

        #1;

        if (uut.reg_write !== 1'b0)
            $fatal(1, "FAIL: Register write enable active during fault");

        repeat (2) begin
            @(posedge clk);
            #1;
        end

        if (uut.rf0.registers[3] !== 16'hBEEF)
            $fatal(1, "FAIL: Register R3 modified during invalid-PC fault");

        $display("PASS: LDI blocked during invalid-PC fault");

        // --------------------------------------------
        // FINAL CHECKS
        // --------------------------------------------

        if (debug_pc !== 16'd256)
            $fatal(1, "FAIL: PC changed during fault");

        if (uut.pc_fault !== 1'b1)
            $fatal(1, "FAIL: PC fault was cleared unexpectedly");

        $display("-----------------------------------");
        $display("INVALID WRITE PROTECTION PASSED");
        $display("PC          = %0d", debug_pc);
        $display("Memory[10]  = %h", uut.data_memory.mem[10]);
        $display("R3          = %h", uut.rf0.registers[3]);
        $display("-----------------------------------");

        $finish;

    end

endmodule

