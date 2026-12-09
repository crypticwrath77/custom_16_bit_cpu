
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

