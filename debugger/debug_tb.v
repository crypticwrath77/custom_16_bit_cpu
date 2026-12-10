
`timescale 1ns/1ps

module debug_tb;

    reg clk;
    reg reset;

    cpu_pipeline uut (
        .clk(clk),
        .reset(reset)
    );

    reg [8*256-1:0] command_line;

    integer command;
    integer arg1;
    integer arg2;
    integer count;
    integer scan_count;
    integer i;

    // ========================================================
    // CLOCK
    // ========================================================

    task tick;
        begin
            #5 clk = 1'b1;
            #5 clk = 1'b0;
            #1;
        end
    endtask

    // ========================================================
    // REGISTER INSPECTION
    // ========================================================

    task show_registers;
        begin
            $display("");
            $display("========== REGISTERS ==========");

            for (i = 0; i < 8; i = i + 1) begin
                if (i == 0)
                    $display("R%0d = 0000", i);
                else
                    $display("R%0d = %04h",
                             i,
                             uut.rf0.registers[i]);
            end

            $display("===============================");
        end
    endtask

    // ========================================================
    // MEMORY INSPECTION
    // ========================================================

    task show_memory;
        input integer start_addr;
        input integer words;

        integer j;

        begin
            $display("");
            $display("========== DATA MEMORY ==========");

            if (start_addr < 0 || start_addr >= 256 ||
                words <= 0) begin

                $display("Invalid memory range.");

            end else begin

                for (j = 0; j < words; j = j + 1) begin

                    if ((start_addr + j) < 256) begin
                        $display("MEM[%0d] = %04h",
                                 start_addr + j,
                                 uut.dmem0.mem[start_addr + j]);
                    end

                end
            end

            $display("=================================");
        end
    endtask

    // ========================================================
    // PIPELINE INSPECTION
    // ========================================================

    task show_pipeline;
        begin
            $display("");
            $display("========== PIPELINE STATE ==========");

            $display("PC       = %04h", uut.pc);

            $display("------------------------------------");

            $display("IF/ID    PC=%04h INST=%04h",
                     uut.IF_ID_pc,
                     uut.IF_ID_instruction);

            $display("ID/EX    PC=%04h OPCODE=%h RD=%0d",
                     uut.ID_EX_pc,
                     uut.ID_EX_opcode,
                     uut.ID_EX_rd);

            $display("EX/MEM   RESULT=%04h RD=%0d RW=%b MR=%b MW=%b",
                     uut.EX_MEM_alu_result,
                     uut.EX_MEM_rd,
                     uut.EX_MEM_reg_write,
                     uut.EX_MEM_mem_read,
                     uut.EX_MEM_mem_write);

            $display("MEM/WB   ALU=%04h MEM=%04h RD=%0d RW=%b MR=%b",
                     uut.MEM_WB_alu_result,
                     uut.MEM_WB_mem_data,
                     uut.MEM_WB_rd,
                     uut.MEM_WB_reg_write,
                     uut.MEM_WB_mem_read);

            $display("------------------------------------");

            $display("STALL=%b BRANCH_TAKEN=%b HALT=%b",
                     uut.load_use_stall,
                     uut.branch_taken,
                     uut.is_halt);

            $display("====================================");
        end
    endtask

    // ========================================================
    // INITIALIZATION
    // ========================================================

    initial begin

        clk = 0;
        reset = 1;

        // Apply reset across a rising clock edge.
        tick;

        reset = 0;

        $display("DEBUGGER_READY");
        $display("@@END");
        $fflush;

        // ====================================================
        // COMMAND LOOP
        // ====================================================

        forever begin

            command_line = 0;
            command = -1;
            arg1 = 0;
            arg2 = 0;

            // Read one command from C frontend.
            count = $fgets(command_line, 32'h80000000);

            // Exit if stdin is closed.
            if (count == 0) begin
                $display("DEBUGGER_STDIN_CLOSED");
                $fflush;
                $finish;
            end

            // Parse command and optional arguments.
            scan_count = $sscanf(
                command_line,
                "%d %d %d",
                command,
                arg1,
                arg2
            );

            if (scan_count < 1) begin

                $display("ERROR_INVALID_COMMAND");

            end else begin

                case (command)

                    // ========================================
                    // STEP
                    // ========================================

                    1: begin

                        tick;

                        $display("CYCLE_COMPLETE");
                        $display("PC=%04h", uut.pc);

                    end

                    // ========================================
                    // REGISTERS
                    // ========================================

                    2: begin

                        show_registers;

                    end

                    // ========================================
                    // MEMORY
                    // ========================================

                    3: begin

                        show_memory(arg1, arg2);

                    end

                    // ========================================
                    // PIPELINE
                    // ========================================

                    4: begin

                        show_pipeline;

                    end

                    // ========================================
                    // RESET
                    // ========================================

                    5: begin

                        reset = 1;

                        tick;

                        reset = 0;

                        $display("CPU_RESET");

                    end

                    // ========================================
                    // QUIT
                    // ========================================

                    9: begin

                        $display("DEBUGGER_EXIT");
                        $display("@@END");
                        $fflush;

                        $finish;

                    end

                    // ========================================
                    // UNKNOWN COMMAND
                    // ========================================

                    default: begin

                        $display("ERROR_UNKNOWN_COMMAND: %0d",
                                 command);

                    end

                endcase

            end

            // End of response: notify C frontend.
            $display("@@END");
            $fflush;

        end

    end

endmodule

