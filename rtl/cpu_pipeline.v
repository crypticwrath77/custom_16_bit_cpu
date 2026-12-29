/*
  5-stage pipelined 16-bit RISC CPU

  IF  : read PC, fetch instruction from imem, latch into IF_ID
  ID  : decode opcode -> control signals, read register file
        (with bypass from WB), latch into ID_EX
  EX  : ALU (with forwarding from EX/MEM and MEM/WB), resolve branches,
        latch into EX_MEM
  MEM : LOAD/STORE to data memory, latch into MEM_WB
  WB  : write result back to the register file

  Hazard handling:
    - RAW hazards     : forwarding from EX/MEM and MEM/WB into the ALU inputs
    - same-cycle WB   : register file bypass in ID (write and read same reg)
    - load-use hazard : one-cycle stall (PC and IF/ID held, bubble into ID/EX)
    - control hazards : branch/jump resolved in EX, flush IF/ID and ID/EX
    - HALT            : holds PC and IF/ID once HALT reaches ID
    - memory stall    : data memory takes several cycles (slow_dmem); while a
                        LOAD/STORE waits in MEM, PC, IF/ID, ID/EX and EX/MEM
                        are held and a bubble goes into MEM/WB

  Memory map:
    0x0000-0x00FF : data memory (256 words, addr[7:0], 10-cycle access)
    0xFFF0        : cycle counter, read-only (LOAD returns low 16 bits, 1 cycle)
                    e.g.  LDI r1, 0x0F ; NOR r1, r1, r1   -> r1 = 0xFFF0

  Instruction field layout (matches assembler.py):
    R-type : op[15:12] rd[11:9] rs1[8:6] rs2[5:3]
    LDI    : op[15:12] rd[11:9] imm8[7:0]
    LOAD   : op[15:12] rd[11:9] ra[8:6]            -> rd = mem[R[ra]]
    STORE  : op[15:12] ra[11:9] rs[8:6]            -> mem[R[ra]] = R[rs]
    BEQ/BNE: op[15:12] rs1[11:9] rs2[8:6] off6[5:0]
    JMP    : op[15:12] addr12[11:0]
*/
module cpu_pipeline(
    input  wire        clk,
    input  wire        reset,
    // Debug outputs: what is being written back each cycle, and the PC.
    // Needed so synthesis keeps the CPU (logic that drives no output is
    // removed), and useful as chip pins for watching the CPU run.
    output wire [15:0] wb_value,     // value written to a register this cycle
    output wire [2:0]  wb_reg,       // which register
    output wire        wb_valid,     // 1 when a register is written
    output wire [15:0] pc_out        // current program counter
);
    reg [15:0] pc;

    // ---------------- pipeline registers ----------------

    // IF/ID
    reg [15:0] IF_ID_instruction;
    reg [15:0] IF_ID_pc;

    // ID/EX
    reg [15:0] ID_EX_read1, ID_EX_read2;
    reg [7:0]  ID_EX_imm8;
    reg [11:0] ID_EX_imm12;
    reg [5:0]  ID_EX_offset6;
    reg [15:0] ID_EX_pc;
    reg [2:0]  ID_EX_rd, ID_EX_rs1, ID_EX_rs2;
    reg [3:0]  ID_EX_alu_op;
    reg [3:0]  ID_EX_opcode;
    reg        ID_EX_alu_src;
    reg        ID_EX_reg_write, ID_EX_mem_read;
    reg        ID_EX_mem_write, ID_EX_is_branch;

    // EX/MEM
    reg [15:0] EX_MEM_alu_result, EX_MEM_read2;
    reg [2:0]  EX_MEM_rd;
    reg        EX_MEM_zero_flag;
    reg        EX_MEM_reg_write, EX_MEM_mem_read, EX_MEM_mem_write;

    // MEM/WB
    reg [15:0] MEM_WB_alu_result, MEM_WB_mem_data;
    reg [2:0]  MEM_WB_rd;
    reg        MEM_WB_reg_write, MEM_WB_mem_read;

    // ---------------- module output wires ----------------
    wire [15:0] instruction;
    wire [15:0] rf_read1, rf_read2;
    wire [15:0] alu_result;
    wire        zero_flag;
    wire [15:0] mem_read_data;

    // ---------------- ID stage: decode ----------------
    wire [3:0]  opcode  = IF_ID_instruction[15:12];
    wire [2:0]  rd      = IF_ID_instruction[11:9];
    wire [2:0]  rs1     = IF_ID_instruction[8:6];
    wire [2:0]  rs2     = IF_ID_instruction[5:3];
    wire [7:0]  imm8    = IF_ID_instruction[7:0];

    // ID stage control signals
    reg         reg_write, mem_read, mem_write;
    reg         alu_src, is_branch, is_halt;
    reg [3:0]   alu_op;

    // BEQ/BNE/STORE keep their two registers in bits [11:9] and [8:6]
    wire [2:0]  branch_rs1 = IF_ID_instruction[11:9];
    wire [2:0]  branch_rs2 = IF_ID_instruction[8:6];
    wire        use_alt_fields = is_branch | mem_write;
    wire [2:0]  rf_rs1 = use_alt_fields ? branch_rs1 : rs1;
    wire [2:0]  rf_rs2 = use_alt_fields ? branch_rs2 : rs2;

    // ---------------- WB stage wire ----------------
    wire [15:0] wb_data = MEM_WB_mem_read ? MEM_WB_mem_data : MEM_WB_alu_result;

    // ---------------- ID stage: register file bypass ----------------
    // If the instruction in WB is writing the register we are reading right
    // now, take the value straight from WB (the regfile only updates at the
    // clock edge, so it would still return the old value).
    wire [15:0] id_read1 = (MEM_WB_reg_write && MEM_WB_rd != 3'b000 && MEM_WB_rd == rf_rs1)
                           ? wb_data : rf_read1;
    wire [15:0] id_read2 = (MEM_WB_reg_write && MEM_WB_rd != 3'b000 && MEM_WB_rd == rf_rs2)
                           ? wb_data : rf_read2;

    // ---------------- load-use hazard ----------------
    // A LOAD is in EX and the instruction in ID needs its result: stall once.
    wire load_use_stall = ID_EX_mem_read && (ID_EX_rd != 3'b000) &&
                          (ID_EX_rd == rf_rs1 || ID_EX_rd == rf_rs2);

    // ---------------- memory stall ----------------
    // A LOAD/STORE in MEM waits until slow_dmem raises ready.
    wire mem_req   = EX_MEM_mem_read | EX_MEM_mem_write;
    wire mem_ready;
    wire stall_mem = mem_req & ~mem_ready;

    // ---------------- EX stage: forwarding ----------------
    // The instruction in MEM may be a LOAD, in which case its result is the
    // data memory output and not the ALU result.
    wire [15:0] mem_stage_result = EX_MEM_mem_read ? mem_read_data : EX_MEM_alu_result;

    wire fwd_a_mem = EX_MEM_reg_write && (EX_MEM_rd != 3'b000) && (EX_MEM_rd == ID_EX_rs1);
    wire fwd_a_wb  = MEM_WB_reg_write && (MEM_WB_rd != 3'b000) && (MEM_WB_rd == ID_EX_rs1);
    wire fwd_b_mem = EX_MEM_reg_write && (EX_MEM_rd != 3'b000) && (EX_MEM_rd == ID_EX_rs2);
    wire fwd_b_wb  = MEM_WB_reg_write && (MEM_WB_rd != 3'b000) && (MEM_WB_rd == ID_EX_rs2);

    // EX/MEM is newer than MEM/WB, so it has priority
    wire [15:0] fwd_a = fwd_a_mem ? mem_stage_result :
                        fwd_a_wb  ? wb_data          : ID_EX_read1;
    wire [15:0] fwd_b = fwd_b_mem ? mem_stage_result :
                        fwd_b_wb  ? wb_data          : ID_EX_read2;

    // LDI ignores rs1 (its bits overlap the immediate field)
    wire [15:0] alu_a = (ID_EX_opcode == 4'b1100) ? 16'b0 : fwd_a;

    // STORE: address = R[ra] + 0, and the data (fwd_b) goes to memory
    wire [15:0] alu_b = ID_EX_alu_src   ? {8'b0, ID_EX_imm8} :
                        ID_EX_mem_write ? 16'b0              : fwd_b;

    // ---------------- EX stage: branch resolution ----------------
    wire branch_taken = ID_EX_is_branch && (
        (ID_EX_opcode == 4'b1000) ||                    // JMP
        (ID_EX_opcode == 4'b1001 &&  zero_flag) ||      // BEQ
        (ID_EX_opcode == 4'b1010 && !zero_flag)         // BNE
    );

    wire [15:0] branch_target =
        (ID_EX_opcode == 4'b1000) ? {4'b0, ID_EX_imm12} :
        ID_EX_pc + {{10{ID_EX_offset6[5]}}, ID_EX_offset6};

    // ---------------- module instantiations ----------------

    imem imem0 (
        .addr(pc),
        .instruction(instruction)
    );

    regfile rf0 (
        .clk(clk),
        .write_enable(MEM_WB_reg_write),
        .rs1(rf_rs1),
        .rs2(rf_rs2),
        .rd(MEM_WB_rd),
        .write_data(wb_data),
        .read1(rf_read1),
        .read2(rf_read2)
    );

    alu alu0 (
        .a(alu_a),
        .b(alu_b),
        .op(ID_EX_alu_op),
        .result(alu_result),
        .zero_flag(zero_flag)
    );

    // Slow data memory: 10 cycles per access, cycle counter at 0xFFF0.
    // The full 16-bit address goes in so 0xFFF0 can be decoded; normal
    // accesses still use addr[7:0] like dmem_async did.


   // Data memory system: pipeline -> dcache -> slow_dmem
   //   dcache   : 16-line direct-mapped cache, hits answered in 1 cycle
   //   slow_dmem: 10-cycle main memory, cycle counter at 0xFFF0
   wire        m_req, m_we, m_ready;
   wire [15:0] m_addr, m_wdata, m_rdata;

   dcache dc0 (
	       .clk(clk), .rst(reset),
	       // pipeline side
	       .req(mem_req), .we(EX_MEM_mem_write),
	       .addr(EX_MEM_alu_result), .wdata(EX_MEM_read2),
	       .rdata(mem_read_data), .ready(mem_ready),
	       // memory side
	       .mem_req(m_req), .mem_we(m_we), .mem_addr(m_addr),
	       .mem_wdata(m_wdata), .mem_rdata(m_rdata), .mem_ready(m_ready)
	       );

   slow_dmem #(.IDX_W(8), .LATENCY(10)) dmem0 (
					       .clk(clk), .rst(reset),
					       .req(m_req), .we(m_we), .addr(m_addr), .wdata(m_wdata),
					       .rdata(m_rdata), .ready(m_ready)
					       );
   

   
    // ---------------- IF stage ----------------
    always @(posedge clk) begin
        if (reset) begin
            pc                <= 16'b0;
            IF_ID_instruction <= 16'b0;
            IF_ID_pc          <= 16'b0;
        end else if (stall_mem) begin
            // memory busy: hold PC and IF/ID. Checked before branch_taken,
            // because a branch in EX must wait for the stall to end too.
            pc                <= pc;
        end else if (branch_taken) begin
            // checked first so a wrong-path HALT still gets flushed
            pc                <= branch_target;
            IF_ID_instruction <= 16'b0;
            IF_ID_pc          <= 16'b0;
        end else if (load_use_stall || is_halt) begin
            // hold PC and IF/ID
            pc                <= pc;
        end else begin
            IF_ID_instruction <= instruction;
            IF_ID_pc          <= pc;
            pc                <= pc + 1;
        end
    end

    // ---------------- ID stage: control unit ----------------
    always @(*) begin
        reg_write = 0; mem_read  = 0; mem_write = 0;
        alu_src   = 0; is_branch = 0; is_halt   = 0;
        alu_op    = 4'b0000;

        case (opcode)
            4'b0000: begin reg_write=1; alu_op=4'b0000; end  // ADD
            4'b0001: begin reg_write=1; alu_op=4'b0001; end  // SUB
            4'b0010: begin reg_write=1; alu_op=4'b0010; end  // MUL
            4'b0011: begin reg_write=1; alu_op=4'b0011; end  // NAND
            4'b0100: begin reg_write=1; alu_op=4'b0100; end  // NOR
            4'b0101: begin reg_write=1; alu_op=4'b0000; end  // MOV
            4'b1100: begin reg_write=1; alu_src=1;      end  // LDI
            4'b0110: begin reg_write=1; mem_read=1;     end  // LOAD
            4'b0111: begin mem_write=1;                 end  // STORE
            4'b1000: begin is_branch=1;                 end  // JMP
            4'b1001: begin is_branch=1; alu_op=4'b0001; end  // BEQ
            4'b1010: begin is_branch=1; alu_op=4'b0001; end  // BNE
            4'b1011: begin is_halt=1;                   end  // HALT
        endcase
    end

    // ---------------- ID/EX pipeline register ----------------
    always @(posedge clk) begin
        if (!reset && stall_mem) begin
            // memory busy: hold ID/EX, but refresh the operands with the
            // forwarded values. The instruction in WB that this one depends
            // on leaves the pipeline during the stall, so without this the
            // forwarded value would be lost and the stale one used.
            ID_EX_read1     <= fwd_a;
            ID_EX_read2     <= fwd_b;
        end else if (reset || branch_taken || load_use_stall) begin
            // flush / bubble
            ID_EX_read1     <= 0; ID_EX_read2     <= 0;
            ID_EX_imm8      <= 0; ID_EX_rd        <= 0;
            ID_EX_rs1       <= 0; ID_EX_rs2       <= 0;
            ID_EX_alu_op    <= 0; ID_EX_alu_src   <= 0;
            ID_EX_reg_write <= 0; ID_EX_mem_read  <= 0;
            ID_EX_mem_write <= 0; ID_EX_is_branch <= 0;
            ID_EX_opcode    <= 0; ID_EX_imm12     <= 0;
            ID_EX_offset6   <= 0; ID_EX_pc        <= 0;
        end else begin
            ID_EX_read1     <= id_read1;
            ID_EX_read2     <= id_read2;
            ID_EX_imm8      <= imm8;
            ID_EX_imm12     <= IF_ID_instruction[11:0];
            ID_EX_offset6   <= IF_ID_instruction[5:0];
            ID_EX_pc        <= IF_ID_pc;
            ID_EX_rd        <= rd;
            ID_EX_rs1       <= rf_rs1;   // muxed, so BEQ/BNE/STORE forward correctly
            ID_EX_rs2       <= rf_rs2;
            ID_EX_alu_op    <= alu_op;
            ID_EX_alu_src   <= alu_src;
            ID_EX_reg_write <= reg_write;
            ID_EX_mem_read  <= mem_read;
            ID_EX_mem_write <= mem_write;
            ID_EX_is_branch <= is_branch;
            ID_EX_opcode    <= opcode;
        end
    end

    // ---------------- EX/MEM pipeline register ----------------
    always @(posedge clk) begin
        if (reset) begin
            EX_MEM_alu_result <= 0; EX_MEM_read2     <= 0;
            EX_MEM_rd         <= 0; EX_MEM_zero_flag <= 0;
            EX_MEM_reg_write  <= 0; EX_MEM_mem_read  <= 0;
            EX_MEM_mem_write  <= 0;
        end else if (stall_mem) begin
            // memory busy: hold EX/MEM so addr/data stay stable for slow_dmem
        end else begin
            EX_MEM_alu_result <= alu_result;
            EX_MEM_read2      <= fwd_b;     // forwarded value, so STORE data is current
            EX_MEM_rd         <= ID_EX_rd;
            EX_MEM_zero_flag  <= zero_flag;
            EX_MEM_reg_write  <= ID_EX_reg_write;
            EX_MEM_mem_read   <= ID_EX_mem_read;
            EX_MEM_mem_write  <= ID_EX_mem_write;
        end
    end

    // ---------------- MEM/WB pipeline register ----------------
    always @(posedge clk) begin
        if (reset) begin
            MEM_WB_alu_result <= 0; MEM_WB_mem_data  <= 0;
            MEM_WB_rd         <= 0; MEM_WB_reg_write <= 0;
            MEM_WB_mem_read   <= 0;
        end else if (stall_mem) begin
            // memory busy: bubble into WB so nothing is written twice
            MEM_WB_reg_write  <= 0;
            MEM_WB_mem_read   <= 0;
        end else begin
            MEM_WB_alu_result <= EX_MEM_alu_result;
            MEM_WB_mem_data   <= mem_read_data;
            MEM_WB_rd         <= EX_MEM_rd;
            MEM_WB_reg_write  <= EX_MEM_reg_write;
            MEM_WB_mem_read   <= EX_MEM_mem_read;
        end
    end
    // ---------------- debug outputs ----------------
    assign wb_value = wb_data;
    assign wb_reg   = MEM_WB_rd;
    assign wb_valid = MEM_WB_reg_write;
    assign pc_out   = pc;
endmodule
