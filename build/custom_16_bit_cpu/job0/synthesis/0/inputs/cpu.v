////////////////////////////////////////////////////////////////
// Start:
//   File: /sc_work/rtl/cpu.v

/*
    16-BIT CPU

    ISA:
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

    Instruction memory is external to this CPU.
*/
module cpu (
    input wire clk,
    input wire reset,
    // External instruction interface
    input wire [15:0] instruction,
    output wire [15:0] instruction_address,
    // Debug outputs
    output wire [15:0] debug_pc,
    output wire [15:0] debug_instruction,
    output wire [15:0] debug_alu_result,
    output wire [15:0] debug_register_data
);
    // ------------------------------------------------
    // PROGRAM COUNTER
    // ------------------------------------------------
    reg [15:0] pc;
    reg pc_fault;
    assign debug_pc = pc;
    assign instruction_address = pc;
    wire pc_invalid = |pc[15:8];
    // ------------------------------------------------
    // INSTRUCTION FIELDS
    // ------------------------------------------------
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
        !reset &&
        !pc_invalid &&
        !pc_fault;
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
        reg_write = 1'b0;
        mem_read  = 1'b0;
        mem_write = 1'b0;
        alu_src   = 1'b0;
        is_branch = 1'b0;
        is_halt   = 1'b0;
        alu_op = 4'b0000;
        if (!reset && !pc_invalid && !pc_fault) begin
            case (opcode)
                // ADD
                4'b0000: begin
                    reg_write = 1'b1;
                    alu_op = 4'b0000;
                end
                // SUB
                4'b0001: begin
                    reg_write = 1'b1;
                    alu_op = 4'b0001;
                end
                // MUL
                4'b0010: begin
                    reg_write = 1'b1;
                    alu_op = 4'b0010;
                end
                // NAND
                4'b0011: begin
                    reg_write = 1'b1;
                    alu_op = 4'b0011;
                end
                // NOR
                4'b0100: begin
                    reg_write = 1'b1;
                    alu_op = 4'b0100;
                end
                // MOV
                4'b0101: begin
                    reg_write = 1'b1;
                    alu_op = 4'b0000;
                end
                // LDI
                4'b1100: begin
                    reg_write = 1'b1;
                    alu_src = 1'b1;
                end
                // LOAD
                4'b0110: begin
                    if (!load_pending)
                        mem_read = 1'b1;
                    else
                        reg_write = 1'b1;
                end
                // STORE
                4'b0111: begin
                    mem_write = 1'b1;
                end
                // JMP
                4'b1000: begin
                    is_branch = 1'b1;
                end
                // BEQ
                4'b1001: begin
                    is_branch = 1'b1;
                    alu_op = 4'b0001;
                end
                // BNE
                4'b1010: begin
                    is_branch = 1'b1;
                    alu_op = 4'b0001;
                end
                // HALT
                4'b1011: begin
                    is_halt = 1'b1;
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
    always @(posedge clk) begin
        if (reset) begin
            pc <= 16'b0;
            load_pending <= 1'b0;
            load_rd <= 3'b0;
            pc_fault <= 1'b0;
        end
        // Invalid instruction address
        else if (pc_invalid) begin
            pc_fault <= 1'b1;
            load_pending <= 1'b0;
            pc <= pc;
        end
        // Already faulted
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
            pc <= pc + 16'd1;
        end
        // HALT
        else if (is_halt) begin
            pc <= pc;
        end
        // JMP
        else if (opcode == 4'b1000) begin
            pc <= {4'b0000, addrj};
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
            pc <= pc + 16'd1;
        end
    end
endmodule
// End:
//   File: /sc_work/rtl/cpu.v
////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////
// Start:
//   File: /sc_work/rtl/alu.v

module alu(
           input wire [15:0] a,
           input wire [15:0] b,
           input wire [3:0] op,
           output reg [15:0] result,
           output wire zero_flag // this is for the bne beq ops when you compare two shits and see if the diff is zero or not zero
           );
   assign zero_flag = (result == 16'b0) ? 1'b1 : 1'b0;
   always @(*) begin
      case (op)
        4'b0000: result = a+b;
        4'b0001: result = a-b;
        4'b0010: result = a*b;
        4'b0011: result = ~(a&b);
        4'b0100: result = ~(a|b);
        default: result = 16'b0;
      endcase // case (op)
   end
endmodule
// End:
//   File: /sc_work/rtl/alu.v
////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////
// Start:
//   File: /sc_work/rtl/regfile.v

module regfile(
    input wire clk,
    input wire write_enable,
    input wire [2:0] rs1,
    input wire [2:0] rs2,
    input wire [2:0] rd,
    input wire [15:0] write_data,
    output wire [15:0] read1,
    output wire [15:0] read2
);
    // Eight 16-bit registers.
    // R0 is logically hardwired to zero.
    reg [15:0] registers [0:7];
    // Asynchronous read port 1.
    assign read1 = (rs1 == 3'b000)
                 ? 16'h0000
                 : registers[rs1];
    // Asynchronous read port 2.
    assign read2 = (rs2 == 3'b000)
                 ? 16'h0000
                 : registers[rs2];
    // Synchronous write port.
    // Writes to R0 are ignored.
    always @(posedge clk) begin
        if (write_enable && rd != 3'b000) begin
            registers[rd] <= write_data;
        end
    end
endmodule
// End:
//   File: /sc_work/rtl/regfile.v
////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////
// Start:
//   File: /sc_work/rtl/dmem.v

module dmem (
    input wire clk,
    input wire write_enable,
    input wire [7:0] addr,
    input wire [15:0] write_data,
    output reg [15:0] read_data
);
    reg [15:0] mem [0:255];
    always @(posedge clk) begin
        read_data <= mem[addr];
        if (write_enable) begin
            mem[addr] <= write_data;
        end
    end
endmodule
// End:
//   File: /sc_work/rtl/dmem.v
////////////////////////////////////////////////////////////////
