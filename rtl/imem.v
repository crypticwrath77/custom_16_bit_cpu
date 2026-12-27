module imem (
    input wire [7:0] addr,
    output wire [15:0] instruction
);
    reg [15:0] mem [0:255];
    initial begin
        $readmemh("out.hex", mem);
    end
    assign instruction = mem[addr];

endmodule // imem
