
`timescale 1ns/1ps

module tb_control_boundary;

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

    // Reset CPU and set starting PC.
    task reset_and_set_pc;
        input [15:0] start_pc;
        begin
            @(negedge clk);
            reset = 1;

            @(posedge clk);
            #1;

            @(negedge clk);
            reset = 0;
            uut.pc = start_pc;
        end
    endtask

    // Check that an invalid destination causes a fault.
    task check_fault;
        input [15:0] expected_pc;
        begin
            @(posedge clk);
            #1;

            if (debug_pc !== expected_pc)
                $fatal(1, "FAIL: Incorrect destination PC");

            @(posedge clk);
            #1;

            if (uut.pc_fault !== 1'b1)
                $fatal(1, "FAIL: Invalid destination did not trigger fault");

            if (debug_pc !== expected_pc)
                $fatal(1, "FAIL: PC changed after fault");
        end
    endtask

    initial begin

        // Initialize instruction memory with NOPs.
        for (i = 0; i < 256; i = i + 1)
            instruction_memory.mem[i] = 16'h0000;

        // ------------------------------------------------
        // TEST 1: JMP TO ADDRESS 256
        // JMP 0x100 = 16'h8100
        // ------------------------------------------------

        instruction_memory.mem[10] = 16'h8100;

        reset_and_set_pc(16'd10);
        check_fault(16'd256);

        $display("PASS: JMP to address 256 triggers fault");

        // ------------------------------------------------
        // TEST 2: BEQ TAKEN TO ADDRESS 256
        // BEQ R0, R0, +2
        // PC = 254 + 2 = 256
        // ------------------------------------------------

        instruction_memory.mem[254] = 16'h9002;

        reset_and_set_pc(16'd254);
        check_fault(16'd256);

        $display("PASS: Taken BEQ to address 256 triggers fault");

        // ------------------------------------------------
        // TEST 3: BNE TAKEN TO ADDRESS 256
        // BNE R1, R0, +2
        // R1 = 1, R0 = 0
        // ------------------------------------------------

        uut.rf0.registers[1] = 16'd1;
        instruction_memory.mem[254] = 16'hA202;

        reset_and_set_pc(16'd254);
        check_fault(16'd256);

        $display("PASS: Taken BNE to address 256 triggers fault");

        // ------------------------------------------------
        // TEST 4: BNE NOT TAKEN
        // BNE R1, R0, +2
        // R1 = 0, R0 = 0
        // Sequential PC = 255
        // ------------------------------------------------

        uut.rf0.registers[1] = 16'd0;

        reset_and_set_pc(16'd254);

        @(posedge clk);
        #1;

        if (debug_pc !== 16'd255)
            $fatal(1, "FAIL: Untaken BNE should advance to PC=255");

        if (uut.pc_fault !== 1'b0)
            $fatal(1, "FAIL: Untaken BNE triggered PC fault");

        $display("PASS: Untaken BNE does not trigger branch fault");

        // ------------------------------------------------
        // FINAL RESULT
        // ------------------------------------------------

        $display("-----------------------------------");
        $display("CONTROL FLOW BOUNDARY TESTS PASSED");
        $display("-----------------------------------");

        $finish;

    end

endmodule

