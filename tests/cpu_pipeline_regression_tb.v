
`timescale 1ns/1ps

module cpu_pipeline_regression_tb;

    reg clk;
    reg reset;

    cpu_pipeline uut (
        .clk(clk),
        .reset(reset)
    );

    integer passed;
    integer failed;
    integer i;

    // Clock: 10 ns period
    initial clk = 0;
    always #5 clk = ~clk;

    // ------------------------------------------------
    // Instruction encoders
    // ------------------------------------------------

    function [15:0] LDI;
        input [2:0] rd;
        input [7:0] imm;
        begin
            LDI = {4'hC, rd, 1'b0, imm};
        end
    endfunction


    function [15:0] ADD;
        input [2:0] rd;
        input [2:0] rs1;
        input [2:0] rs2;
        begin
            ADD = {4'h0, rd, rs1, rs2, 3'b000};
        end
    endfunction

    function [15:0] SUB;
        input [2:0] rd;
        input [2:0] rs1;
        input [2:0] rs2;
        begin
            SUB = {4'h1, rd, rs1, rs2, 3'b000};
        end
    endfunction

    function [15:0] LOAD;
        input [2:0] rd;
        input [2:0] ra;
        begin
            LOAD = {4'h6, rd, ra, 6'b000000};
        end
    endfunction

    function [15:0] STORE;
        input [2:0] ra;
        input [2:0] rs;
        begin
            STORE = {4'h7, ra, rs, 6'b000000};
        end
    endfunction

    function [15:0] BEQ;
        input [2:0] rs1;
        input [2:0] rs2;
        input [5:0] offset;
        begin
            BEQ = {4'h9, rs1, rs2, offset};
        end
    endfunction

    function [15:0] BNE;
        input [2:0] rs1;
        input [2:0] rs2;
        input [5:0] offset;
        begin
            BNE = {4'hA, rs1, rs2, offset};
        end
    endfunction

    function [15:0] JMP;
        input [11:0] addr;
        begin
            JMP = {4'h8, addr};
        end
    endfunction

    localparam [15:0] HALT = 16'hB000;

    // ------------------------------------------------
    // Test preparation
    // ------------------------------------------------

    task prepare;
        integer j;
        begin
            reset = 1'b1;

            repeat (3) @(posedge clk);
            #1;

            // Clear instruction memory
            for (j = 0; j < 256; j = j + 1)
                uut.imem0.mem[j] = 16'h0000;

            // Clear data memory
            for (j = 0; j < 256; j = j + 1)
                uut.dmem0.mem[j] = 16'h0000;

            // Clear register file
            for (j = 0; j < 8; j = j + 1)
                uut.rf0.registers[j] = 16'h0000;

            // Keep reset asserted while the test program is being loaded.
        end
    endtask

    // Release reset only after instruction/data/register initialization
    // and program loading are complete. The first active clock edge fetches
    // instruction memory address 0.
    task start_program;
        begin
            reset = 1'b0;
            @(posedge clk);
            #1;
        end
    endtask

    // ------------------------------------------------
    // Run program until pipeline has drained
    // ------------------------------------------------

    task run_program;
        begin
            repeat (40) @(posedge clk);
            #2;
        end
    endtask

    // ------------------------------------------------
    // Register assertion
    // ------------------------------------------------

    task check_reg;
        input [2:0] reg_num;
        input [15:0] expected;
        input [255:0] description;

        begin
            if (uut.rf0.registers[reg_num] === expected) begin
                $display("PASS: %0s | R%0d = %0d",
                         description, reg_num,
                         uut.rf0.registers[reg_num]);
                passed = passed + 1;
            end
            else begin
                $display("FAIL: %0s | R%0d expected %0d, got %0d",
                         description, reg_num, expected,
                         uut.rf0.registers[reg_num]);
                failed = failed + 1;
            end
        end
    endtask

    // ------------------------------------------------
    // Memory assertion
    // ------------------------------------------------

    task check_mem;
        input [7:0] addr;
        input [15:0] expected;
        input [255:0] description;

        begin
            if (uut.dmem0.mem[addr] === expected) begin
                $display("PASS: %0s | MEM[%0d] = %0d",
                         description, addr,
                         uut.dmem0.mem[addr]);
                passed = passed + 1;
            end
            else begin
                $display("FAIL: %0s | MEM[%0d] expected %0d, got %0d",
                         description, addr, expected,
                         uut.dmem0.mem[addr]);
                failed = failed + 1;
            end
        end
    endtask

    // ------------------------------------------------
    // Test 1: Arithmetic RAW dependencies
    // ------------------------------------------------

    task test_arithmetic_dependencies;
        begin
            $display("\nTEST 1: Arithmetic dependencies");

            prepare();

            uut.imem0.mem[0] = LDI(1, 5);
            uut.imem0.mem[1] = LDI(2, 7);
            uut.imem0.mem[2] = ADD(3, 1, 2);
            uut.imem0.mem[3] = ADD(4, 3, 2);
            uut.imem0.mem[4] = HALT;

            start_program();
            run_program();

            check_reg(3, 16'd12, "ADD R1 + R2");
            check_reg(4, 16'd19, "Dependent ADD");
        end
    endtask

    // ------------------------------------------------
    // Test 2: EX/MEM forwarding
    // ------------------------------------------------

    task test_ex_mem_forwarding;
        begin
            $display("\nTEST 2: EX/MEM forwarding");

            prepare();

            uut.imem0.mem[0] = LDI(1, 10);
            uut.imem0.mem[1] = LDI(2, 3);
            uut.imem0.mem[2] = ADD(3, 1, 2);
            uut.imem0.mem[3] = ADD(4, 3, 1);
            uut.imem0.mem[4] = HALT;

            start_program();
            run_program();

            check_reg(3, 16'd13, "First ADD");
            check_reg(4, 16'd23, "EX/MEM forwarded result");
        end
    endtask

    // ------------------------------------------------
    // Test 3: MEM/WB forwarding
    // ------------------------------------------------

    task test_mem_wb_forwarding;
        begin
            $display("\nTEST 3: MEM/WB forwarding");

            prepare();

            uut.imem0.mem[0] = LDI(1, 9);
            uut.imem0.mem[1] = LDI(2, 2);
            uut.imem0.mem[2] = LDI(5, 1);
            uut.imem0.mem[3] = ADD(3, 1, 2);
            uut.imem0.mem[4] = HALT;

            start_program();
            run_program();

            check_reg(3, 16'd11, "MEM/WB forwarded operands");
        end
    endtask

    // ------------------------------------------------
    // Test 4: LOAD -> ADD load-use hazard
    // ------------------------------------------------

    task test_load_add;
        begin
            $display("\nTEST 4: LOAD -> ADD");

            prepare();

            uut.imem0.mem[0] = LDI(1, 10);
            uut.imem0.mem[1] = LDI(2, 77);
            uut.imem0.mem[2] = STORE(1, 2);
            uut.imem0.mem[3] = LOAD(3, 1);
            uut.imem0.mem[4] = ADD(4, 3, 2);
            uut.imem0.mem[5] = HALT;

            start_program();
            run_program();

            check_reg(3, 16'd77, "LOAD result");
            check_reg(4, 16'd154, "LOAD -> ADD result");
        end
    endtask

    // ------------------------------------------------
    // Test 5: LOAD -> STORE
    // ------------------------------------------------

    task test_load_store;
        begin
            $display("\nTEST 5: LOAD -> STORE");

            prepare();

            uut.imem0.mem[0] = LDI(1, 10);
            uut.imem0.mem[1] = LDI(2, 20);
            uut.imem0.mem[2] = LDI(3, 55);
            uut.imem0.mem[3] = STORE(1, 3);
            uut.imem0.mem[4] = LOAD(4, 1);
            uut.imem0.mem[5] = STORE(2, 4);
            uut.imem0.mem[6] = HALT;

            start_program();
            run_program();

            check_reg(4, 16'd55, "LOAD value");
            check_mem(20, 16'd55, "LOAD -> STORE forwarding");
        end
    endtask

    // ------------------------------------------------
    // Test 6: BEQ and BNE
    // ------------------------------------------------

    task test_beq_bne;
        begin
            $display("\nTEST 6: BEQ and BNE");

            prepare();

            // BEQ taken: PC 2 -> PC 5
            uut.imem0.mem[0] = LDI(1, 5);
            uut.imem0.mem[1] = LDI(2, 5);
            uut.imem0.mem[2] = BEQ(1, 2, 6'd3);
            uut.imem0.mem[3] = LDI(3, 99);
            uut.imem0.mem[4] = LDI(3, 98);
            uut.imem0.mem[5] = LDI(3, 42);

            // BNE taken: PC 6 -> PC 9
            uut.imem0.mem[6] = LDI(4, 10);
            uut.imem0.mem[7] = BNE(1, 4, 6'd2);
            uut.imem0.mem[8] = LDI(5, 99);
            uut.imem0.mem[9] = LDI(5, 33);

            // BNE not taken: equal operands
            uut.imem0.mem[10] = BNE(1, 2, 6'd2);
            uut.imem0.mem[11] = LDI(6, 66);
            uut.imem0.mem[12] = LDI(6, 77);
            uut.imem0.mem[13] = HALT;

            start_program();
            run_program();

            check_reg(3, 16'd42, "BEQ taken");
            check_reg(5, 16'd33, "BNE taken");
            check_reg(6, 16'd77, "BNE not taken");
        end
    endtask

    // ------------------------------------------------
    // Test 7: Branch flushing
    // ------------------------------------------------

    task test_branch_flush;
        begin
            $display("\nTEST 7: Branch flushing");

            prepare();

            uut.imem0.mem[0] = LDI(1, 1);
            uut.imem0.mem[1] = LDI(2, 1);
            uut.imem0.mem[2] = BEQ(1, 2, 6'd3);
            uut.imem0.mem[3] = LDI(7, 99);
            uut.imem0.mem[4] = LDI(7, 88);
            uut.imem0.mem[5] = LDI(3, 42);
            uut.imem0.mem[6] = HALT;

            start_program();
            run_program();

            check_reg(7, 16'd0, "Wrong-path instructions flushed");
            check_reg(3, 16'd42, "Branch target executed");
        end
    endtask

    // ------------------------------------------------
    // Test 8: JMP
    // ------------------------------------------------

    task test_jump;
        begin
            $display("\nTEST 8: JMP");

            prepare();

            uut.imem0.mem[0] = LDI(1, 10);
            uut.imem0.mem[1] = JMP(12'd5);
            uut.imem0.mem[2] = LDI(2, 99);
            uut.imem0.mem[3] = LDI(2, 88);
            uut.imem0.mem[4] = LDI(2, 77);
            uut.imem0.mem[5] = LDI(3, 55);
            uut.imem0.mem[6] = HALT;

            start_program();
            run_program();

            check_reg(2, 16'd0, "JMP flushes wrong-path instructions");
            check_reg(3, 16'd55, "JMP target executed");
        end
    endtask

    // ------------------------------------------------
    // Test 9: HALT and reset
    // ------------------------------------------------

    task test_halt_reset;
        reg [15:0] saved_pc;
        begin
            $display("\nTEST 9: HALT and reset");

            prepare();

            uut.imem0.mem[0] = LDI(1, 25);
            uut.imem0.mem[1] = HALT;
            uut.imem0.mem[2] = LDI(2, 99);

            start_program();
            run_program();

            check_reg(1, 16'd25, "Instruction before HALT");
            check_reg(2, 16'd0, "Instruction after HALT not executed");

            // Confirm PC remains stable while halted
            saved_pc = uut.pc;
            repeat (5) @(posedge clk);
            #2;

            if (uut.pc === saved_pc) begin
                $display("PASS: HALT holds the program counter");
                passed = passed + 1;
            end
            else begin
                $display("FAIL: HALT did not hold the program counter");
                failed = failed + 1;
            end

            // Reset CPU
            reset = 1'b1;
            @(posedge clk);
            #2;

            if (uut.pc === 16'd0) begin
                $display("PASS: Reset returns PC to zero");
                passed = passed + 1;
            end
            else begin
                $display("FAIL: Reset did not clear PC");
                failed = failed + 1;
            end

            reset = 1'b0;
        end
    endtask

    // ------------------------------------------------
    // Main regression sequence
    // ------------------------------------------------

    initial begin

        passed = 0;
        failed = 0;
        reset  = 1;

        $dumpfile("pipeline_regression.vcd");
        $dumpvars(0, cpu_pipeline_regression_tb);

        $display("\n============================================");
        $display("       CPU-16 PIPELINE REGRESSION");
        $display("============================================");

        test_arithmetic_dependencies();
        test_ex_mem_forwarding();
        test_mem_wb_forwarding();
        test_load_add();
        test_load_store();
        test_beq_bne();
        test_branch_flush();
        test_jump();
        test_halt_reset();

        $display("\n============================================");
        $display("       PIPELINE REGRESSION SUMMARY");
        $display("============================================");

        $display("Total checks : %0d", passed + failed);
        $display("Passed       : %0d", passed);
        $display("Failed       : %0d", failed);

        if (failed == 0)
            $display("\nALL PIPELINE TESTS PASSED!");
        else
            $display("\nPIPELINE REGRESSION FAILED!");

        $display("============================================");

        $finish;
    end

endmodule

