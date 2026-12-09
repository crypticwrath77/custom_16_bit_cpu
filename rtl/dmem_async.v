
module dmem_async (
    input wire clk,
    input wire write_enable,
    input wire [7:0] addr,
    input wire [15:0] write_data,
    output wire [15:0] read_data
);

    reg [15:0] mem [0:255];

    // Asynchronous read
    assign read_data = mem[addr];

    // Synchronous write
    always @(posedge clk) begin
        if (write_enable) begin
            mem[addr] <= write_data;
        end
    end

endmodule

