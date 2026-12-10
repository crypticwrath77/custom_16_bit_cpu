module stdin_test;
    reg [8*128-1:0] line;
    integer n;

    initial begin
        $display("READY");

        n = $fgets(line, 32'h80000000);

        $display("READ_COUNT=%0d", n);
        $display("INPUT=%0s", line);
        $display("@@END");

        $finish;
    end
endmodule
