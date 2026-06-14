module cpu_pipeline_tb;
    reg clk, reset;

    cpu_pipeline dut (
        .clk(clk),
        .reset(reset)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("pipeline.vcd");
        $dumpvars(0, cpu_pipeline_tb);

        reset = 1;
        @(posedge clk); #1;
        @(posedge clk); #1;
        reset = 0;

        repeat(25) begin
            @(posedge clk); #1;
           $display("PC=%0d | IF=%h | ID_EX_op=%h | branch_taken=%b | zero=%b | ID_EX_r1=%0d ID_EX_r2=%0d | R1=%0d",
                    dut.pc,
                    dut.IF_ID_instruction,
                    dut.ID_EX_opcode,
                    dut.branch_taken,
                    dut.zero_flag,
                    dut.ID_EX_read1,
                    dut.ID_EX_read2,
                    dut.rf0.registers[1]
                    );
        end
        $finish;
    end

endmodule
