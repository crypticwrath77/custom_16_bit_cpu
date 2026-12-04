
`timescale 1ns/1ps

module tb_alu_edge;

    reg [15:0] a;
    reg [15:0] b;
    reg [3:0] op;

    wire [15:0] result;
    wire zero_flag;

    integer passed = 0;

    alu uut (
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .zero_flag(zero_flag)
    );

    task check_result;
        input [15:0] expected;
        input [8*40:1] test_name;
        begin
            #10;

            if (result !== expected) begin
                $display("FAIL: %0s", test_name);
                $display("Expected: %h | Actual: %h",
                         expected, result);
                $fatal(1);
            end

            passed = passed + 1;
            $display("PASS: %0s | Result = %h",
                     test_name, result);
        end
    endtask

    initial begin

        // ADD overflow: FFFF + 0001 = 0000
        a = 16'hFFFF;
        b = 16'h0001;
        op = 4'b0000;
        check_result(16'h0000, "ADD overflow");

        // ADD maximum: FFFF + FFFF = FFFE
        a = 16'hFFFF;
        b = 16'hFFFF;
        op = 4'b0000;
        check_result(16'hFFFE, "ADD maximum");

        // SUB underflow: 0000 - 0001 = FFFF
        a = 16'h0000;
        b = 16'h0001;
        op = 4'b0001;
        check_result(16'hFFFF, "SUB underflow");

        // SUB equal: 1234 - 1234 = 0000
        a = 16'h1234;
        b = 16'h1234;
        op = 4'b0001;
        check_result(16'h0000, "SUB equal operands");

        // MUL: FFFF * 0002 = 1FFFE
        // Lower 16 bits = FFFE
        a = 16'hFFFF;
        b = 16'h0002;
        op = 4'b0010;
        check_result(16'hFFFE, "MUL overflow");

        // MUL: 8000 * 0002 = 10000
        // Lower 16 bits = 0000
        a = 16'h8000;
        b = 16'h0002;
        op = 4'b0010;
        check_result(16'h0000, "MUL truncation");

        // MUL: 0100 * 0100 = 10000
        // Lower 16 bits = 0000
        a = 16'h0100;
        b = 16'h0100;
        op = 4'b0010;
        check_result(16'h0000, "MUL large operands");

        // Check zero flag.
        if (zero_flag !== 1'b1)
            $fatal(1, "FAIL: Zero flag incorrect");

        $display("PASS: Zero flag");

        $display("-----------------------------------");
        $display("ALU EDGE TESTS PASSED: %0d", passed);
        $display("-----------------------------------");

        $finish;

    end

endmodule

