module imem (
    input wire [7:0] addr,
    output wire [15:0] instruction
);

    reg [15:0] mem [0:255];

    integer i;

    // Initialize instruction memory to NOP.
    initial begin
        for (i = 0; i < 256; i = i + 1)
            mem[i] = 16'h0000;

        // Load the actual program.
        $readmemh("out.hex", mem);
    end

    // Asynchronous instruction read.
    assign instruction = mem[addr];

endmodule
