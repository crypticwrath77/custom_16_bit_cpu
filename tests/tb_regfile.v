
`timescale 1ns/1ps

module tb_regfile;

    reg clk = 0;
    reg write_enable = 0;

    reg [2:0] rs1;
    reg [2:0] rs2;
    reg [2:0] rd;

    reg [15:0] write_data;

    wire [15:0] read1;
    wire [15:0] read2;

    integer i;

    regfile uut (
        .clk(clk),
        .write_enable(write_enable),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(write_data),
        .read1(read1),
        .read2(read2)
    );

    always #5 clk = ~clk;

    // Write one register.
    task write_register;
        input [2:0] address;
        input [15:0] data;
        begin
            @(negedge clk);
            rd = address;
            write_data = data;
            write_enable = 1;

            @(posedge clk);
            #1;

            write_enable = 0;
        end
    endtask

    initial begin

        // --------------------------------------------
        // INITIALIZE SIGNALS
        // --------------------------------------------

        rs1 = 0;
        rs2 = 0;
        rd = 0;
        write_data = 0;

        // --------------------------------------------
        // TEST 1: R0 MUST ALWAYS READ ZERO
        // --------------------------------------------

        write_register(3'd0, 16'hFFFF);

        rs1 = 3'd0;
        rs2 = 3'd0;
        #1;

        if (read1 !== 16'h0000 || read2 !== 16'h0000)
            $fatal(1, "FAIL: R0 is not hardwired to zero");

        $display("PASS: R0 reads zero after attempted write");

        // --------------------------------------------
        // TEST 2: WRITE TO R1–R7
        // --------------------------------------------

        for (i = 1; i <= 7; i = i + 1)
            write_register(i, 16'h1000 + i);

        $display("PASS: Writes completed for R1–R7");

        // --------------------------------------------
        // TEST 3: READ EVERY REGISTER
        // --------------------------------------------

        for (i = 1; i <= 7; i = i + 1) begin

            rs1 = i;
            #1;

            if (read1 !== (16'h1000 + i))
                $fatal(1, "FAIL: Incorrect value in R%0d", i);

        end

        $display("PASS: All registers R1–R7 read correctly");

        // --------------------------------------------
        // TEST 4: SIMULTANEOUS TWO-PORT READ
        // --------------------------------------------

        rs1 = 3'd2;
        rs2 = 3'd6;

        #1;

        if (read1 !== 16'h1002)
            $fatal(1, "FAIL: Read port 1 incorrect");

        if (read2 !== 16'h1006)
            $fatal(1, "FAIL: Read port 2 incorrect");

        $display("PASS: Simultaneous two-port read");

        // --------------------------------------------
        // TEST 5: READ R0 ON ONE PORT, R5 ON OTHER
        // --------------------------------------------

        rs1 = 3'd0;
        rs2 = 3'd5;

        #1;

        if (read1 !== 16'h0000)
            $fatal(1, "FAIL: R0 read port 1 incorrect");

        if (read2 !== 16'h1005)
            $fatal(1, "FAIL: R5 read port 2 incorrect");

        $display("PASS: Mixed R0 and normal register read");

        // --------------------------------------------
        // FINAL RESULT
        // --------------------------------------------

        $display("-----------------------------------");
        $display("REGISTER FILE TESTS PASSED");
        $display("R0 = %h", read1);
        $display("-----------------------------------");

        $finish;

    end

endmodule

