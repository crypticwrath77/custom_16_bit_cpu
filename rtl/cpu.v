/*
    ADD    0000
    SUB    0001
    MUL    0010
    NAND   0011
    NOR    0100
    MOV    0101
    LOAD   0110
    STORE  0111
    JMP    1000
    BEQ    1001
    BNE    1010
    HALT   1011
    LDI    1100
*/

module cpu (
    input wire clk,
    input wire reset,

    output wire [15:0] debug_pc,
    output wire [15:0] debug_instruction,
    output wire [15:0] debug_alu_result,
    output wire [15:0] debug_register_data
);

    // ------------------------------------------------
    // PROGRAM COUNTER
    // ------------------------------------------------

    reg [15:0] pc;

    assign debug_pc = pc;
   wire pc_invalid = |pc[15:8];
   reg  pc_fault;

    // ------------------------------------------------
    // INSTRUCTION FIELDS
    // ------------------------------------------------

    wire [15:0] instruction;

    wire [3:0] opcode = instruction[15:12];

    wire [2:0] rd  = instruction[11:9];
    wire [2:0] rs1 = instruction[8:6];
    wire [2:0] rs2 = instruction[5:3];

    wire [7:0] imm8 = instruction[7:0];

    wire [11:0] addrj = instruction[11:0];
    wire [5:0] offset6 = instruction[5:0];

    wire [2:0] branch_rs1 = instruction[11:9];
    wire [2:0] branch_rs2 = instruction[8:6];

    assign debug_instruction = instruction;

    // ------------------------------------------------
    // LOAD CONTROL
    // ------------------------------------------------

    reg load_pending;
    reg [2:0] load_rd;

    wire load_request =
        (opcode == 4'b0110) &&
        !load_pending &&
        !reset;

    // Remember destination register during LOAD
    wire [2:0] regfile_rd =
        load_pending ? load_rd : rd;


    // ------------------------------------------------
    // CONTROL SIGNALS
    // ------------------------------------------------

    reg reg_write;
    reg mem_read;
    reg mem_write;

    reg alu_src;
    reg is_branch;
    reg is_halt;

    reg [3:0] alu_op;


    // ------------------------------------------------
    // DATAPATH SIGNALS
    // ------------------------------------------------

    wire [15:0] read1;
    wire [15:0] read2;

    wire [15:0] alu_result;
    wire zero_flag;

    wire [15:0] mem_read_data;

    // LOAD writeback uses memory data.
    wire [15:0] write_data =
        load_pending ? mem_read_data : alu_result;

    assign debug_alu_result = alu_result;
    assign debug_register_data = write_data;


    // ------------------------------------------------
    // ALU INPUT SELECTION
    // ------------------------------------------------

    wire use_alt_fields = is_branch | mem_write;

    wire [2:0] alu_rs1 =
        use_alt_fields ? branch_rs1 : rs1;

    wire [2:0] alu_rs2 =
        use_alt_fields ? branch_rs2 : rs2;

    wire [15:0] alu_a =
        (opcode == 4'b1100) ? 16'b0 : read1;

    wire [15:0] alu_b =
        alu_src ? {8'b0, imm8} :
        (mem_write ? 16'b0 : read2);


    // ------------------------------------------------
    // INSTRUCTION MEMORY
    // ------------------------------------------------

   imem imem0 (
               .addr(pc[7:0]),
               .instruction(instruction)
               );


    // ------------------------------------------------
    // REGISTER FILE
    // ------------------------------------------------

    regfile rf0 (
        .clk(clk),
        .write_enable(reg_write),

        .rs1(alu_rs1),
        .rs2(alu_rs2),

        .rd(regfile_rd),
        .write_data(write_data),

        .read1(read1),
        .read2(read2)
    );


    // ------------------------------------------------
    // ALU
    // ------------------------------------------------

    alu alu0 (
        .a(alu_a),
        .b(alu_b),
        .op(alu_op),

        .result(alu_result),
        .zero_flag(zero_flag)
    );


    // ------------------------------------------------
    // DATA MEMORY
    // ------------------------------------------------

   dmem data_memory (
                     .clk(clk),
                     .write_enable(mem_write),
                     .addr(alu_result[7:0]),
                     .write_data(read2),
                     .read_data(mem_read_data)
                     );

    // ------------------------------------------------
    // MAIN CONTROL UNIT
    // ------------------------------------------------

    always @(*) begin

        // Default control values
        reg_write = 0;
        mem_read  = 0;
        mem_write = 0;

        alu_src   = 0;
        is_branch = 0;
        is_halt   = 0;

        alu_op = 4'b0000;

       if (!reset && !pc_invalid && !pc_fault) begin
            case (opcode)

                // ADD
                4'b0000: begin
                    reg_write = 1;
                    alu_op = 4'b0000;
                end

                // SUB
                4'b0001: begin
                    reg_write = 1;
                    alu_op = 4'b0001;
                end

                // MUL
                4'b0010: begin
                    reg_write = 1;
                    alu_op = 4'b0010;
                end

                // NAND
                4'b0011: begin
                    reg_write = 1;
                    alu_op = 4'b0011;
                end

                // NOR
                4'b0100: begin
                    reg_write = 1;
                    alu_op = 4'b0100;
                end

                // MOV
                4'b0101: begin
                    reg_write = 1;
                    alu_op = 4'b0000;
                end

                // LDI
                4'b1100: begin
                    reg_write = 1;
                    alu_src = 1;
                end

                // LOAD
                4'b0110: begin

                    if (!load_pending) begin
                        // Memory request phase
                        mem_read = 1;
                    end
                    else begin
                        // Memory writeback phase
                        reg_write = 1;
                    end

                end

                // STORE
                4'b0111: begin
                    mem_write = 1;
                end

                // JMP
                4'b1000: begin
                    is_branch = 1;
                end

                // BEQ
                4'b1001: begin
                    is_branch = 1;
                    alu_op = 4'b0001;
                end

                // BNE
                4'b1010: begin
                    is_branch = 1;
                    alu_op = 4'b0001;
                end

                // HALT
                4'b1011: begin
                    is_halt = 1;
                end

                default: begin
                    // No operation
                end

            endcase

        end

    end


    // ------------------------------------------------
    // PROGRAM COUNTER AND LOAD STATE
    // ------------------------------------------------

// ------------------------------------------------
// PROGRAM COUNTER AND LOAD STATE
// ------------------------------------------------

always @(posedge clk) begin
    if (reset) begin
        pc <= 16'b0;
        load_pending <= 1'b0;
        load_rd <= 3'b0;
        pc_fault <= 1'b0;
    end
    // Invalid instruction address: halt permanently
    else if (pc_invalid) begin
        pc_fault <= 1'b1;
        load_pending <= 1'b0;
        pc <= pc;
    end
    // Already halted because of invalid PC
    else if (pc_fault) begin
        pc <= pc;
    end
    // LOAD: first clock edge
    else if (load_request) begin
        load_rd <= rd;
        load_pending <= 1'b1;
        pc <= pc;
    end
    // LOAD: second clock edge
    else if (load_pending) begin
        load_pending <= 1'b0;
        pc <= pc + 1'b1;
    end
    // HALT
    else if (is_halt) begin
        pc <= pc;
    end
    // JMP
    else if (opcode == 4'b1000) begin
        pc <= {4'b0, addrj};
    end
    // BEQ
    else if (opcode == 4'b1001 && zero_flag) begin
        pc <= pc + {{10{offset6[5]}}, offset6};
    end
    // BNE
    else if (opcode == 4'b1010 && !zero_flag) begin
        pc <= pc + {{10{offset6[5]}}, offset6};
    end
    // Normal instruction
    else begin
        pc <= pc + 1'b1;
    end

end
endmodule

/*
    ADD    0000
    SUB    0001
    MUL    0010
    NAND   0011
    NOR    0100
    MOV    0101
    LOAD   0110
    STORE  0111
    JMP    1000
    BEQ    1001
    BNE    1010
    HALT   1011
    LDI    1100
*/

