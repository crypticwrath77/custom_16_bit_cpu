
module imem (
    input wire [7:0] addr,
    output wire [15:0] instruction
);

    reg [15:0] mem [0:255];

    // Simulation program initialization.
    initial begin
        $readmemh("out.hex", mem);
    end

    // Asynchronous instruction read.
    assign instruction = mem[addr];

endmodule

