`timescale 1ns/1ps

// -----------------------------------------------------------------------------
// CPU-16 FINAL PIPELINE VERIFICATION TESTBENCH
//
// DUT: cpu_pipeline
// Dependencies: alu, regfile, imem, dmem_async
//
// Coverage:
//   1. Arithmetic RAW dependencies and EX/MEM + MEM/WB forwarding
//   2. Register-zero hardwired behaviour
//   3. Consecutive loads and load-use interlock
//   4. Store with recently-produced address and data
//   5. Load-to-store data forwarding
//   6. Back-to-back branch instructions, taken/not-taken branches
//   7. Branch and jump flushing
//   8. HALT and reset behaviour
//   9. Deterministic randomized straight-line programs checked against
//      an instruction-level reference model (all ALU ops, LDI, LOAD, STORE,
//      MOV; includes random RAW dependencies and memory aliasing)
//
// This testbench intentionally uses hierarchical access to the DUT memories
// and register file, matching the current cpu_pipeline instance names:
//   uut.imem0.mem[], uut.dmem0.mem[], uut.rf0.registers[]
// -----------------------------------------------------------------------------

module cpu_pipeline_final_tb;

    reg clk;
    reg reset;

    cpu_pipeline uut (
        .clk(clk),
        .reset(reset)
    );

    integer passed;
    integer failed;
    integer checks;
    integer test_number;

    reg [31:0] rng_state;
    reg [15:0] model_regs [0:7];
    reg [15:0] model_mem  [0:255];

    integer i;

    initial clk = 1'b0;
    always #5 clk = ~clk;

    localparam [15:0] HALT = 16'hB000;

    // -------------------------------------------------------------------------
    // Instruction encoders. These match the field layout in cpu_pipeline.v.
    // -------------------------------------------------------------------------

    function [15:0] LDI;
        input [2:0] rd;
        input [7:0] imm;
        begin LDI = {4'hC, rd, 1'b0, imm}; end
    endfunction

    function [15:0] RTYPE;
        input [3:0] op;
        input [2:0] rd;
        input [2:0] rs1;
        input [2:0] rs2;
        begin RTYPE = {op, rd, rs1, rs2, 3'b000}; end
    endfunction

    function [15:0] ADD;
        input [2:0] rd, rs1, rs2;
        begin ADD = RTYPE(4'h0, rd, rs1, rs2); end
    endfunction

    function [15:0] SUB;
        input [2:0] rd, rs1, rs2;
        begin SUB = RTYPE(4'h1, rd, rs1, rs2); end
    endfunction

    function [15:0] MUL;
        input [2:0] rd, rs1, rs2;
        begin MUL = RTYPE(4'h2, rd, rs1, rs2); end
    endfunction

    function [15:0] NAND_OP;
        input [2:0] rd, rs1, rs2;
        begin NAND_OP = RTYPE(4'h3, rd, rs1, rs2); end
    endfunction

    function [15:0] NOR_OP;
        input [2:0] rd, rs1, rs2;
        begin NOR_OP = RTYPE(4'h4, rd, rs1, rs2); end
    endfunction

    // MOV is encoded as ADD rs1 + R0. R0 is architecturally hardwired to zero.
    function [15:0] MOV;
        input [2:0] rd, rs1;
        begin MOV = RTYPE(4'h5, rd, rs1, 3'b000); end
    endfunction

    function [15:0] LOAD;
        input [2:0] rd, ra;
        begin LOAD = {4'h6, rd, ra, 6'b000000}; end
    endfunction

    function [15:0] STORE;
        input [2:0] ra, rs;
        begin STORE = {4'h7, ra, rs, 6'b000000}; end
    endfunction

    function [15:0] JMP;
        input [11:0] addr;
        begin JMP = {4'h8, addr}; end
    endfunction

    function [15:0] BEQ;
        input [2:0] rs1, rs2;
        input [5:0] offset;
        begin BEQ = {4'h9, rs1, rs2, offset}; end
    endfunction

    function [15:0] BNE;
        input [2:0] rs1, rs2;
        input [5:0] offset;
        begin BNE = {4'hA, rs1, rs2, offset}; end
    endfunction

    // -------------------------------------------------------------------------
    // Common setup and execution tasks
    // -------------------------------------------------------------------------

    task prepare;
        integer k;
        begin
            reset = 1'b1;
            repeat (3) @(posedge clk);
            #1;

            for (k = 0; k < 256; k = k + 1) begin
                uut.imem0.mem[k] = 16'h0000;
                uut.dmem0.mem[k] = 16'h0000;
            end

            for (k = 0; k < 8; k = k + 1)
                uut.rf0.registers[k] = 16'h0000;
        end
    endtask

    task start_program;
        begin
            // Called only after all program words have been loaded.
            reset = 1'b0;
            @(posedge clk);
            #1;
        end
    endtask

    task run_program;
        input integer cycles;
        begin
            repeat (cycles) @(posedge clk);
            #2;
        end
    endtask

    task check_reg;
        input [2:0] reg_num;
        input [15:0] expected;
        input [8*64-1:0] description;
        begin
            checks = checks + 1;
            if (uut.rf0.registers[reg_num] === expected) begin
                passed = passed + 1;
                $display("PASS: %0s | R%0d = 0x%04h", description,
                         reg_num, uut.rf0.registers[reg_num]);
            end else begin
                failed = failed + 1;
                $display("FAIL: %0s | R%0d expected 0x%04h, got 0x%04h",
                         description, reg_num, expected,
                         uut.rf0.registers[reg_num]);
            end
        end
    endtask

    task check_mem;
        input [7:0] addr;
        input [15:0] expected;
        input [8*64-1:0] description;
        begin
            checks = checks + 1;
            if (uut.dmem0.mem[addr] === expected) begin
                passed = passed + 1;
                $display("PASS: %0s | MEM[%0d] = 0x%04h", description,
                         addr, uut.dmem0.mem[addr]);
            end else begin
                failed = failed + 1;
                $display("FAIL: %0s | MEM[%0d] expected 0x%04h, got 0x%04h",
                         description, addr, expected, uut.dmem0.mem[addr]);
            end
        end
    endtask

    // -------------------------------------------------------------------------
    // Test 1: dependency chain and forwarding priority
    // -------------------------------------------------------------------------

    task test_arithmetic_forwarding;
        begin
            $display("\nTEST 1: Arithmetic dependencies and forwarding");
            prepare();
            uut.imem0.mem[0] = LDI(1, 8'd5);
            uut.imem0.mem[1] = LDI(2, 8'd7);
            uut.imem0.mem[2] = ADD(3, 1, 2);
            uut.imem0.mem[3] = ADD(4, 3, 2);
            uut.imem0.mem[4] = SUB(5, 4, 1);
            uut.imem0.mem[5] = HALT;
            start_program();
            run_program(40);
            check_reg(3, 16'd12, "ADD with forwarded LDI operands");
            check_reg(4, 16'd19, "EX/MEM dependent ADD");
            check_reg(5, 16'd14, "Forwarded SUB result");
        end
    endtask

    // -------------------------------------------------------------------------
    // Test 2: R0 is hardwired to zero, including attempted writes
    // -------------------------------------------------------------------------

    task test_register_zero;
        begin
            $display("\nTEST 2: Register zero behaviour");
            prepare();
            uut.imem0.mem[0] = LDI(0, 8'd99);
            uut.imem0.mem[1] = ADD(1, 0, 0);
            uut.imem0.mem[2] = LDI(2, 8'd23);
            uut.imem0.mem[3] = ADD(0, 2, 2);
            uut.imem0.mem[4] = MOV(3, 2);
            uut.imem0.mem[5] = ADD(4, 3, 0);
            uut.imem0.mem[6] = HALT;
            start_program();
            run_program(40);
            check_reg(0, 16'd0, "R0 ignores writes");
            check_reg(1, 16'd0, "Reads from R0 return zero");
            check_reg(3, 16'd23, "MOV copies source through R0");
            check_reg(4, 16'd23, "R0 remains zero after arithmetic write");
        end
    endtask

    // -------------------------------------------------------------------------
    // Test 3: consecutive loads and a load-use dependency
    // -------------------------------------------------------------------------

    task test_consecutive_loads;
        begin
            $display("\nTEST 3: Consecutive loads and load-use interlock");
            prepare();
            uut.imem0.mem[0] = LDI(1, 8'd10);
            uut.imem0.mem[1] = LDI(2, 8'd20);
            uut.imem0.mem[2] = STORE(1, 2);       // MEM[10] = 20
            uut.imem0.mem[3] = LDI(2, 8'd30);
            uut.imem0.mem[4] = STORE(1, 2);       // MEM[10] = 30
            uut.imem0.mem[5] = LOAD(3, 1);
            uut.imem0.mem[6] = LOAD(4, 1);        // back-to-back LOAD
            uut.imem0.mem[7] = ADD(5, 3, 4);      // immediately uses R4
            uut.imem0.mem[8] = HALT;
            start_program();
            run_program(50);
            check_reg(3, 16'd30, "First consecutive LOAD");
            check_reg(4, 16'd30, "Second consecutive LOAD");
            check_reg(5, 16'd60, "Consumer after consecutive LOADs");
        end
    endtask

    // -------------------------------------------------------------------------
    // Test 4: STORE address and data are both recently-produced values
    // -------------------------------------------------------------------------

    task test_store_forwarding;
        begin
            $display("\nTEST 4: STORE address/data forwarding");
            prepare();
            uut.imem0.mem[0] = LDI(1, 8'd41);
            uut.imem0.mem[1] = LDI(2, 8'd173);
            uut.imem0.mem[2] = STORE(1, 2);
            uut.imem0.mem[3] = LOAD(3, 1);
            uut.imem0.mem[4] = HALT;
            start_program();
            run_program(40);
            check_mem(8'd41, 16'd173, "STORE forwarded address and data");
            check_reg(3, 16'd173, "LOAD observes forwarded STORE operands");
        end
    endtask

    // -------------------------------------------------------------------------
    // Test 5: LOAD -> STORE forwarding of the loaded value
    // -------------------------------------------------------------------------

    task test_load_to_store;
        begin
            $display("\nTEST 5: LOAD-to-STORE forwarding");
            prepare();
            uut.imem0.mem[0] = LDI(1, 8'd10);
            uut.imem0.mem[1] = LDI(2, 8'd20);
            uut.imem0.mem[2] = LDI(3, 8'd55);
            uut.imem0.mem[3] = STORE(1, 3);
            uut.imem0.mem[4] = LOAD(4, 1);
            uut.imem0.mem[5] = STORE(2, 4);
            uut.imem0.mem[6] = HALT;
            start_program();
            run_program(45);
            check_reg(4, 16'd55, "Loaded value");
            check_mem(8'd20, 16'd55, "Loaded value forwarded into STORE");
        end
    endtask

    // -------------------------------------------------------------------------
    // Test 6: adjacent branches; first not taken, second taken
    // -------------------------------------------------------------------------

    task test_back_to_back_branches;
        begin
            $display("\nTEST 6: Back-to-back branches");
            prepare();
            uut.imem0.mem[0] = LDI(1, 8'd7);
            uut.imem0.mem[1] = LDI(2, 8'd7);
            uut.imem0.mem[2] = BNE(1, 2, 6'd2);   // not taken
            uut.imem0.mem[3] = BEQ(1, 2, 6'd3);   // taken to PC 6
            uut.imem0.mem[4] = LDI(7, 8'd99);     // wrong path
            uut.imem0.mem[5] = LDI(7, 8'd88);     // wrong path
            uut.imem0.mem[6] = LDI(3, 8'd42);
            uut.imem0.mem[7] = HALT;
            start_program();
            run_program(45);
            check_reg(3, 16'd42, "Second adjacent branch target");
            check_reg(7, 16'd0, "Taken branch flushes wrong path");
        end
    endtask

    // -------------------------------------------------------------------------
    // Test 7: JMP and branch flush behaviour
    // -------------------------------------------------------------------------

    task test_jump_and_branch_flush;
        begin
            $display("\nTEST 7: JMP and branch flushing");
            prepare();
            uut.imem0.mem[0] = LDI(1, 8'd4);
            uut.imem0.mem[1] = JMP(12'd5);
            uut.imem0.mem[2] = LDI(2, 8'd99);
            uut.imem0.mem[3] = LDI(2, 8'd88);
            uut.imem0.mem[4] = LDI(2, 8'd77);
            uut.imem0.mem[5] = LDI(3, 8'd55);
            uut.imem0.mem[6] = BEQ(1, 1, 6'd3);   // target PC 9
            uut.imem0.mem[7] = LDI(4, 8'd66);
            uut.imem0.mem[8] = LDI(4, 8'd77);
            uut.imem0.mem[9] = LDI(5, 8'd33);
            uut.imem0.mem[10] = HALT;
            start_program();
            run_program(50);
            check_reg(2, 16'd0, "JMP flushes sequential instructions");
            check_reg(3, 16'd55, "JMP target executes");
            check_reg(4, 16'd0, "Taken BEQ flushes wrong path");
            check_reg(5, 16'd33, "BEQ target executes");
        end
    endtask

    // -------------------------------------------------------------------------
    // Test 8: HALT and reset
    // -------------------------------------------------------------------------

    task test_halt_and_reset;
        reg [15:0] halted_pc;
        begin
            $display("\nTEST 8: HALT and reset");
            prepare();
            uut.imem0.mem[0] = LDI(1, 8'd25);
            uut.imem0.mem[1] = HALT;
            uut.imem0.mem[2] = LDI(2, 8'd99);
            start_program();
            run_program(40);
            check_reg(1, 16'd25, "Instruction before HALT retires");
            check_reg(2, 16'd0, "Instruction after HALT is suppressed");
            halted_pc = uut.pc;
            repeat (5) @(posedge clk);
            #2;
            checks = checks + 1;
            if (uut.pc === halted_pc) begin
                passed = passed + 1;
                $display("PASS: PC remains stable during HALT");
            end else begin
                failed = failed + 1;
                $display("FAIL: PC changed during HALT");
            end

            reset = 1'b1;
            @(posedge clk);
            #2;
            checks = checks + 1;
            if (uut.pc === 16'd0) begin
                passed = passed + 1;
                $display("PASS: Reset returns PC to zero");
            end else begin
                failed = failed + 1;
                $display("FAIL: Reset did not return PC to zero");
            end
        end
    endtask

    // -------------------------------------------------------------------------
    // Deterministic PRNG and reference model for randomized straight-line code
    // -------------------------------------------------------------------------

    task next_random;
        output [31:0] value;
        begin
            // 32-bit LCG. Fixed seed makes every run reproducible.
            rng_state = (rng_state * 32'd1664525) + 32'd1013904223;
            value = rng_state;
        end
    endtask

    task model_write_reg;
        input [2:0] rd;
        input [15:0] value;
        begin
            if (rd != 3'b000)
                model_regs[rd] = value;
            model_regs[0] = 16'h0000;
        end
    endtask

    task test_randomized_reference;
        integer k;
        integer op_sel;
        reg [31:0] rv;
        reg [2:0] rd, ra, rb;
        reg [7:0] imm;
        reg [15:0] lhs, rhs, result;
        reg [7:0] address;
        begin
            $display("\nTEST 9: Randomized instruction stream vs reference model");
            prepare();

            // Seed model memory and DUT memory identically.
            for (k = 0; k < 256; k = k + 1) begin
                model_mem[k] = (k * 16'd13) + 16'd7;
                uut.dmem0.mem[k] = model_mem[k];
            end
            for (k = 0; k < 8; k = k + 1)
                model_regs[k] = 16'h0000;

            rng_state = 32'h16C0FFEE;

            // Generate 80 straight-line instructions. No control-flow ops are
            // generated here; branch/jump behaviour is covered by directed tests.
            for (k = 0; k < 80; k = k + 1) begin
                next_random(rv);
                rd = rv[2:0];
                ra = rv[5:3];
                rb = rv[8:6];
                imm = rv[23:16];
                op_sel = rv[12:8] % 9;
                lhs = model_regs[ra];
                rhs = model_regs[rb];
                address = lhs[7:0];
                result = 16'h0000;

                case (op_sel)
                    0: begin // LDI
                        uut.imem0.mem[k] = LDI(rd, imm);
                        result = {8'h00, imm};
                        model_write_reg(rd, result);
                    end
                    1: begin // ADD
                        uut.imem0.mem[k] = ADD(rd, ra, rb);
                        result = lhs + rhs;
                        model_write_reg(rd, result);
                    end
                    2: begin // SUB
                        uut.imem0.mem[k] = SUB(rd, ra, rb);
                        result = lhs - rhs;
                        model_write_reg(rd, result);
                    end
                    3: begin // MUL (16-bit truncation)
                        uut.imem0.mem[k] = MUL(rd, ra, rb);
                        result = lhs * rhs;
                        model_write_reg(rd, result);
                    end
                    4: begin // NAND
                        uut.imem0.mem[k] = NAND_OP(rd, ra, rb);
                        result = ~(lhs & rhs);
                        model_write_reg(rd, result);
                    end
                    5: begin // NOR
                        uut.imem0.mem[k] = NOR_OP(rd, ra, rb);
                        result = ~(lhs | rhs);
                        model_write_reg(rd, result);
                    end
                    6: begin // MOV
                        uut.imem0.mem[k] = MOV(rd, ra);
                        result = lhs;
                        model_write_reg(rd, result);
                    end
                    7: begin // LOAD
                        uut.imem0.mem[k] = LOAD(rd, ra);
                        result = model_mem[address];
                        model_write_reg(rd, result);
                    end
                    8: begin // STORE
                        uut.imem0.mem[k] = STORE(ra, rb);
                        model_mem[address] = rhs;
                    end
                endcase
            end

            uut.imem0.mem[80] = HALT;
            start_program();
            run_program(150);

            // Compare every architectural register and every data-memory word.
            for (k = 0; k < 8; k = k + 1)
                check_reg(k[2:0], model_regs[k], "Random reference-model register");
            for (k = 0; k < 256; k = k + 1)
                check_mem(k[7:0], model_mem[k], "Random reference-model memory");
        end
    endtask

    // -------------------------------------------------------------------------
    // Main regression sequence
    // -------------------------------------------------------------------------

    initial begin
        passed = 0;
        failed = 0;
        checks = 0;
        reset = 1'b1;
        rng_state = 32'h16C0FFEE;

        $dumpfile("cpu_pipeline_final.vcd");
        $dumpvars(0, cpu_pipeline_final_tb);

        $display("\n====================================================");
        $display("          CPU-16 FINAL PIPELINE REGRESSION");
        $display("====================================================");

        test_arithmetic_forwarding();
        test_register_zero();
        test_consecutive_loads();
        test_store_forwarding();
        test_load_to_store();
        test_back_to_back_branches();
        test_jump_and_branch_flush();
        test_halt_and_reset();
        test_randomized_reference();

        $display("\n====================================================");
        $display("                 FINAL SUMMARY");
        $display("====================================================");
        $display("Total checks : %0d", checks);
        $display("Passed       : %0d", passed);
        $display("Failed       : %0d", failed);

        if (failed == 0)
            $display("\nALL FINAL PIPELINE TESTS PASSED!");
        else
            $display("\nFINAL PIPELINE REGRESSION FAILED!");

        $display("====================================================");
        $finish;
    end

endmodule
