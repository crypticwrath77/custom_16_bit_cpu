module alu(
    input wire [15:0] a,
    input wire [15:0] b,
    input wire [3:0] op,
    output reg [15:0] result,
    output wire zero_flag
);

    assign zero_flag = (result == 16'b0);

    always @(*) begin
        case (op)
            4'b0000: result = a + b;
            4'b0001: result = a - b;
            default: result = 16'b0;
        endcase
    end

endmodule
