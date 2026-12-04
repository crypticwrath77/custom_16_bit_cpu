
module dmem (
    input  wire        clk,
    input  wire        read_enable,
    input  wire        write_enable,
    input  wire [15:0] addr,
    input  wire [15:0] write_data,
    output reg  [15:0] read_data
);

    // 256 words, 16 bits per word
    reg [15:0] mem [0:255];

    wire valid_addr = (addr[15:8] == 8'h00);
    wire [7:0] mem_addr = addr[7:0];

    always @(posedge clk) begin

        // Synchronous memory write
        if (write_enable && valid_addr) begin
            mem[mem_addr] <= write_data;
        end

        // Synchronous memory read
        if (read_enable && valid_addr) begin
            read_data <= mem[mem_addr];
        end

    end

endmodule
