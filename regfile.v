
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
