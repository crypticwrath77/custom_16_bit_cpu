
`timescale 1ns/1ps

module tb_pc_boundary;

    reg clk = 0;
    reg reset = 1;

    wire [15:0] instruction;
    wire [15:0] instruction_address;

    wire [15:0] debug_pc;
    wire [15:0] debug_instruction;
    wire [15:0] debug_alu_result;
    wire [15:0] debug_register_data;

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

    integer i;

    initial begin

        // Initialize instruction memory.
        for (i = 0; i < 256; i = i + 1)
            instruction_memory.mem[i] = 16'h0000;

        // Address 0: LDI R1, 1
        instruction_memory.mem[0] = 16'hC201;

        // Reset CPU.
        #12;
        reset = 0;

        // Start at address 254.
        @(negedge clk);
        uut.pc = 16'd254;

        // Execute address 254.
        @(posedge clk);
        #1;

        // Execute address 255.
        @(posedge clk);
        #1;

        if (debug_pc !== 16'd256)
            $fatal(1, "FAIL: Expected PC=256");

        // Allow fault to latch.
        @(posedge clk);
        #1;

        if (uut.pc_fault !== 1'b1)
            $fatal(1, "FAIL: PC fault not detected");

        $display("PASS: Invalid PC detected");

        // Verify PC remains halted.
        repeat (3) begin
            @(posedge clk);
            #1;

            if (debug_pc !== 16'd256)
                $fatal(1, "FAIL: PC changed while faulted");
        end

        $display("PASS: CPU remains halted");

        // Assert reset.
        @(negedge clk);
        reset = 1;

        @(posedge clk);
        #1;

        if (debug_pc !== 16'd0)
            $fatal(1, "FAIL: Reset did not clear PC");

        if (uut.pc_fault !== 1'b0)
            $fatal(1, "FAIL: Reset did not clear PC fault");

        $display("PASS: Reset cleared PC fault");

        // Release reset.
        @(negedge clk);
        reset = 0;

        // Execute instruction at address 0.
        @(posedge clk);
        #1;

        if (debug_pc !== 16'd1)
            $fatal(1, "FAIL: CPU did not resume execution");

        if (uut.rf0.registers[1] !== 16'd1)
            $fatal(1, "FAIL: R1 was not updated after reset");

        $display("PASS: CPU resumed execution after reset");

        $display("-----------------------------------");
        $display("RESET RECOVERY TEST PASSED");
        $display("-----------------------------------");

        $finish;

    end

endmodule

