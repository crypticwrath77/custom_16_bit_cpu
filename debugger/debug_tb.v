
`timescale 1ns/1ps

module debug_tb;

    reg clk;
    reg reset;

    cpu_pipeline uut (
        .clk(clk),
        .reset(reset)
    );

    reg [8*512-1:0] command_line;

    integer command;
    integer arg1;
    integer arg2;
    integer scan_count;

    integer i;
    integer j;
    integer cycles;
    integer max_cycles;

    integer target_pc;
    integer instruction_found;
    integer breakpoint_hit;
    integer skip_breakpoint_once;

    reg [15:0] current_instruction;

    // Breakpoint table: one entry per instruction address.
    reg breakpoints [0:255];

    initial clk = 0;

    /* ========================================================
       CLOCK CONTROL
       ======================================================== */

    task tick;
        begin
            clk = 1'b0;
            #5;
            clk = 1'b1;
            #5;
            clk = 1'b0;
            #1;
        end
    endtask

    /* ========================================================
       REGISTER DISPLAY
       ======================================================== */

    task show_registers;
        begin
            $display("");
            $display("========== REGISTERS ==========");

            for (i = 0; i < 8; i = i + 1) begin
                if (i == 0)
                    $display("R0 = 0000");
                else
                    $display("R%0d = %04h",
                             i, uut.rf0.registers[i]);
            end

            $display("===============================");
        end
    endtask

    /* ========================================================
       DATA MEMORY DISPLAY
       ======================================================== */

    task show_memory;
        input integer start_addr;
        input integer words;

        integer address;

        begin
            if (start_addr < 0 || start_addr > 255 ||
                words < 1 || words > 256) begin
                $display("Invalid memory range.");
            end
            else begin
                $display("");
                $display("========== DATA MEMORY ==========");
                $display("ADDRESS       VALUE");
                $display("-------------------------------");

                for (address = start_addr;
                     address < start_addr + words && address < 256;
                     address = address + 1) begin

                    $display("MEM[%03h]      %04h",
                             address, uut.dmem0.mem[address]);
                end

                $display("=================================");
            end
        end
    endtask

    /* ========================================================
       PIPELINE DISPLAY
       ======================================================== */

    task show_pipeline;
        begin
            $display("");
            $display("============== PIPELINE STATE ==============");

            $display("PC              : %04h", uut.pc);

            $display("");
            $display("IF / ID");
            $display("  PC            : %04h", uut.IF_ID_pc);
            $display("  Instruction   : %04h", uut.IF_ID_instruction);

            $display("");
            $display("ID / EX");
            $display("  PC            : %04h", uut.ID_EX_pc);
            $display("  Opcode        : %h", uut.ID_EX_opcode);
            $display("  RD            : R%0d", uut.ID_EX_rd);

            $display("");
            $display("EX / MEM");
            $display("  ALU Result    : %04h", uut.EX_MEM_alu_result);
            $display("  RD            : R%0d", uut.EX_MEM_rd);
            $display("  Reg Write     : %b", uut.EX_MEM_reg_write);
            $display("  Mem Read      : %b", uut.EX_MEM_mem_read);
            $display("  Mem Write     : %b", uut.EX_MEM_mem_write);

            $display("");
            $display("MEM / WB");
            $display("  ALU Result    : %04h", uut.MEM_WB_alu_result);
            $display("  Memory Data   : %04h", uut.MEM_WB_mem_data);
            $display("  RD            : R%0d", uut.MEM_WB_rd);
            $display("  Reg Write     : %b", uut.MEM_WB_reg_write);
            $display("  Mem Read      : %b", uut.MEM_WB_mem_read);

            $display("");
            $display("HAZARDS");
            $display("  Load Stall    : %b", uut.load_use_stall);
            $display("  Branch Taken  : %b", uut.branch_taken);
            $display("  HALT           : %b", uut.is_halt);

            $display("============================================");
        end
    endtask

    /* ========================================================
       INSTRUCTION DISASSEMBLY
       ======================================================== */

    task disassemble_one;
        input integer address;
        input [15:0] inst;

        reg [3:0] opcode;
        reg [2:0] rd;
        reg [2:0] rs1;
        reg [2:0] rs2;
        reg signed [5:0] offset;

        begin
            opcode = inst[15:12];
            rd     = inst[11:9];
            rs1    = inst[8:6];
            rs2    = inst[5:3];
            offset = inst[5:0];

            $write("%08h    %04h            ",
                   address, inst);

            case (opcode)

                4'h0:
                    $display("ADD R%0d, R%0d, R%0d",
                             rd, rs1, rs2);

                4'h1:
                    $display("SUB R%0d, R%0d, R%0d",
                             rd, rs1, rs2);

                4'h2:
                    $display("MUL R%0d, R%0d, R%0d",
                             rd, rs1, rs2);

                4'h3:
                    $display("NAND R%0d, R%0d, R%0d",
                             rd, rs1, rs2);

                4'h4:
                    $display("NOR R%0d, R%0d, R%0d",
                             rd, rs1, rs2);

                4'h5:
                    $display("MOV R%0d, R%0d", rd, rs1);

                4'h6:
                    $display("LOAD R%0d, [R%0d]", rd, rs1);

                4'h7:
                    $display("STORE R%0d, [R%0d]",
                             rs1, rd);

                4'h8:
                    $display("JMP %0d", inst[11:0]);

                4'h9:
                    $display("BEQ R%0d, R%0d, %0d",
                             inst[11:9], inst[8:6], offset);

                4'hA:
                    $display("BNE R%0d, R%0d, %0d",
                             inst[11:9], inst[8:6], offset);

                4'hB:
                    $display("HALT");

                4'hC:
                    $display("LDI R%0d, %0d (0x%02h)",
                             rd, inst[7:0], inst[7:0]);

                default:
                    $display("UNKNOWN 0x%04h", inst);

            endcase
        end
    endtask

    task show_disassembly;
        input integer start_addr;
        input integer words;

        integer address;

        begin
            if (start_addr < 0)
                start_addr = uut.pc[7:0];

            if (start_addr > 255 ||
                words < 1 ||
                start_addr + words > 256) begin
                $display("Invalid disassembly range.");
            end
            else begin
                $display("");
                $display("========== INSTRUCTION DISASSEMBLY ==========");
                $display("ADDRESS  MACHINE CODE    ASSEMBLY");
                $display("---------------------------------------------");

                for (address = start_addr;
                     address < start_addr + words;
                     address = address + 1) begin

                    disassemble_one(
                        address,
                        uut.imem0.mem[address]
                    );
                end

                $display("=============================================");
            end
        end
    endtask

    /* ========================================================
       BREAKPOINT MANAGEMENT
       ======================================================== */

    task set_breakpoint;
        input integer address;

        begin
            if (address < 0 || address > 255) begin
                $display("Invalid breakpoint address.");
            end
            else if (breakpoints[address]) begin
                $display("Breakpoint already exists at 0x%02h.",
                         address);
            end
            else begin
                breakpoints[address] = 1'b1;
                $display("Breakpoint set at address 0x%02h (%0d).",
                         address, address);
            end
        end
    endtask

    task delete_breakpoint;
        input integer address;

        begin
            if (address < 0 || address > 255) begin
                $display("Invalid breakpoint address.");
            end
            else if (!breakpoints[address]) begin
                $display("No breakpoint at address 0x%02h.",
                         address);
            end
            else begin
                breakpoints[address] = 1'b0;
                $display("Breakpoint removed at 0x%02h.",
                         address);
            end
        end
    endtask

    task list_breakpoints;
        integer found;

        begin
            found = 0;

            $display("");
            $display("========== BREAKPOINTS ==========");

            for (i = 0; i < 256; i = i + 1) begin
                if (breakpoints[i]) begin
                    $display("Address: 0x%02h (%0d)", i, i);
                    found = found + 1;
                end
            end

            if (found == 0)
                $display("No breakpoints set.");

            $display("Total: %0d", found);
            $display("=================================");
        end
    endtask

    task clear_breakpoints;
        begin
            for (i = 0; i < 256; i = i + 1)
                breakpoints[i] = 1'b0;

            $display("All breakpoints cleared.");
        end
    endtask

    /* ========================================================
       BREAKPOINT CHECK
       ======================================================== */
   task check_breakpoint;
      output integer hit;

      integer        pc_address;

      begin
         hit = 0;
         pc_address = uut.pc[7:0];

         if (skip_breakpoint_once) begin
            skip_breakpoint_once = 0;
         end
         else if (breakpoints[pc_address]) begin
            hit = 1;
         end
      end
   endtask

    /* ========================================================
       CYCLE-BASED EXECUTION
       ======================================================== */

    task execute_cycles;
        input integer limit;

        integer executed;
        integer hit;

        begin
            executed = 0;
            hit = 0;

            while (executed < limit &&
                   !uut.is_halt &&
                   !hit) begin

                check_breakpoint(hit);

                if (!hit && !uut.is_halt) begin
                    tick();
                    executed = executed + 1;
                end
            end

            $display("CYCLES_EXECUTED=%0d", executed);
            $display("PC=%04h", uut.pc);

           if (hit) begin
              // Skip this breakpoint once on the next execution command.
              // This allows the CPU to advance past the current instruction.
              skip_breakpoint_once = 1;

              $display("BREAKPOINT_HIT at PC=%04h", uut.pc);
              show_disassembly(uut.pc[7:0], 1);
           end

            else if (uut.is_halt) begin
                $display("HALT_REACHED");
            end
            else begin
                $display("EXECUTION_LIMIT_REACHED");
            end
        end
    endtask

    /* ========================================================
       INSTRUCTION-LEVEL EXECUTION
       ======================================================== */

    task execute_one_instruction;

        integer executed;
        integer hit;
        integer finished;
        integer safety_limit;

        begin
            executed = 0;
            hit = 0;
            finished = 0;
            safety_limit = 20;

            if (uut.is_halt) begin
                $display("CPU is already halted.");
            end
            else begin

                // The instruction currently at the fetch PC is
                // the instruction that this command will execute.
                target_pc = uut.pc[7:0];

                current_instruction =
                    uut.imem0.mem[target_pc];

                $display("");
                $display("========== INSTRUCTION STEP ==========");
                $display("Executing address : 0x%02h", target_pc);

                disassemble_one(
                    target_pc,
                    current_instruction
                );

                // Ignore a breakpoint at the current address for
                // this one instruction-step operation.
                skip_breakpoint_once = 1;

                // Wait until this instruction reaches ID/EX.
                while (!finished &&
                       executed < safety_limit &&
                       !uut.is_halt) begin

                    tick();
                    executed = executed + 1;

                    if (uut.ID_EX_pc[7:0] == target_pc &&
                        uut.ID_EX_opcode ==
                        uut.IF_ID_instruction[15:12]) begin
                        finished = 1;
                    end

                    // The ID/EX PC is the reliable indication that
                    // the target instruction has entered execution.
                    if (uut.ID_EX_pc[7:0] == target_pc)
                        finished = 1;
                end

                if (finished) begin

                    // Advance through EX, MEM and WB.
                    // Three cycles allow the instruction's effects
                    // to become architecturally visible.
                    repeat (3) begin
                        if (!uut.is_halt) begin
                            tick();
                            executed = executed + 1;
                        end
                    end

                    $display("INSTRUCTION_STEP_COMPLETE");
                end
                else begin
                    $display("Unable to identify instruction in pipeline.");
                end

                $display("CYCLES_EXECUTED=%0d", executed);
                $display("PC=%04h", uut.pc);

                $display("");
                show_registers();
                show_pipeline();
            end
        end
    endtask

    /* ========================================================
       RESET
       ======================================================== */

    task reset_cpu;
        begin
            reset = 1'b1;
            tick();
            tick();
            tick();
            reset = 1'b0;

            skip_breakpoint_once = 0;

            $display("CPU_RESET_COMPLETE");
            $display("PC=%04h", uut.pc);
        end
    endtask

    /* ========================================================
       COMMAND PROCESSOR
       ======================================================== */

    initial begin

        command_line = 0;
        command = 0;
        arg1 = 0;
        arg2 = 0;

        skip_breakpoint_once = 0;

        for (i = 0; i < 256; i = i + 1)
            breakpoints[i] = 0;

        clk = 0;
        reset = 1;

        tick();
        reset = 0;

        $display("DEBUGGER_READY");
        $display("@@END");
        $fflush();

        forever begin

            command_line = 0;

            scan_count = $fgets(
                command_line,
                32'h80000000
            );

            if (scan_count == 0) begin
                $display("DEBUGGER_STDIN_CLOSED");
                $display("@@END");
                $fflush();
                $finish;
            end

            command = 0;
            arg1 = 0;
            arg2 = 0;

            scan_count = $sscanf(
                command_line,
                "%d %d %d",
                command,
                arg1,
                arg2
            );

            case (command)

                // STEP N CYCLES
                1: begin
                    cycles = (arg1 > 0) ? arg1 : 1;
                    execute_cycles(cycles);
                end

                // REGISTERS
                2: begin
                    show_registers();
                end

                // DATA MEMORY
                3: begin
                    show_memory(arg1, arg2);
                end

                // PIPELINE
                4: begin
                    show_pipeline();
                end

                // RESET
                5: begin
                    reset_cpu();
                end

                // RUN
                6: begin
                    max_cycles = (arg1 > 0) ? arg1 : 1000;
                    execute_cycles(max_cycles);
                end

                // CONTINUE
                7: begin
                    max_cycles = (arg1 > 0) ? arg1 : 1000;
                    execute_cycles(max_cycles);
                end

                // DISASSEMBLY
                8: begin
                    if (arg1 < 0)
                        show_disassembly(-1, arg2);
                    else
                        show_disassembly(arg1, arg2);
                end

                // QUIT
                9: begin
                    $display("DEBUGGER_EXIT");
                    $display("@@END");
                    $fflush();
                    $finish;
                end

                // CURRENT INSTRUCTION
                10: begin
                    show_disassembly(-1, 1);
                end

                // SET BREAKPOINT
                11: begin
                    set_breakpoint(arg1);
                end

                // DELETE BREAKPOINT
                12: begin
                    delete_breakpoint(arg1);
                end

                // LIST BREAKPOINTS
                13: begin
                    list_breakpoints();
                end

                // CLEAR BREAKPOINTS
                14: begin
                    clear_breakpoints();
                end

                // INSTRUCTION STEP
                15: begin
                    execute_one_instruction();
                end

                default: begin
                    $display("Unknown debugger command: %0d",
                             command);
                end

            endcase

            $display("@@END");
            $fflush();

        end
    end

endmodule
