
`timescale 1ns/1ps

module tb_dmem;

    reg clk = 0;
    reg write_enable = 0;

    reg [7:0] addr;
    reg [15:0] write_data;

    wire [15:0] read_data;

    integer i;

    dmem uut (
        .clk(clk),
        .write_enable(write_enable),
        .addr(addr),
        .write_data(write_data),
        .read_data(read_data)
    );

    always #5 clk = ~clk;

    // Write data to memory.
    task write_memory;
        input [7:0] address;
        input [15:0] data;
        begin
            @(negedge clk);
            addr = address;
            write_data = data;
            write_enable = 1;

            @(posedge clk);
            #1;

            write_enable = 0;
        end
    endtask

    // Read data from memory.
    task read_memory;
        input [7:0] address;
        input [15:0] expected;
        begin
            @(negedge clk);
            addr = address;
            write_enable = 0;

            @(posedge clk);
            #1;

            if (read_data !== expected)
                $fatal(1,
                    "FAIL: Address %0d expected %h, got %h",
                    address, expected, read_data);

            $display("PASS: Read address %0d = %h",
                     address, read_data);
        end
    endtask

    initial begin

        addr = 0;
        write_data = 0;

        // Initialize memory for deterministic simulation.
        for (i = 0; i < 256; i = i + 1)
            uut.mem[i] = 16'h0000;

        // --------------------------------------------
        // TEST 1: WRITE AND READ ADDRESS 0
        // --------------------------------------------

        write_memory(8'd0, 16'h1234);
        read_memory(8'd0, 16'h1234);

        // --------------------------------------------
        // TEST 2: WRITE AND READ ADDRESS 255
        // --------------------------------------------

        write_memory(8'd255, 16'hABCD);
        read_memory(8'd255, 16'hABCD);

        // --------------------------------------------
        // TEST 3: DIFFERENT MEMORY LOCATIONS
        // --------------------------------------------

        write_memory(8'd10, 16'hAAAA);
        write_memory(8'd20, 16'hBBBB);
        write_memory(8'd30, 16'hCCCC);

        read_memory(8'd10, 16'hAAAA);
        read_memory(8'd20, 16'hBBBB);
        read_memory(8'd30, 16'hCCCC);

        // --------------------------------------------
        // TEST 4: SAME-ADDRESS READ AND WRITE
        // --------------------------------------------

        @(negedge clk);
        addr = 8'd10;
        write_data = 16'h5555;
        write_enable = 1;

        @(posedge clk);
        #1;

        // Current RTL schedules read_data <= mem[addr]
        // and mem[addr] <= write_data using nonblocking
        // assignments. Therefore read_data gets OLD data.

        if (read_data !== 16'hAAAA)
            $fatal(1, "FAIL: Read-during-write behaviour incorrect");

        write_enable = 0;

        $display("PASS: Same-address read/write returns old data");

        // Confirm new data was stored.
        read_memory(8'd10, 16'h5555);

        // --------------------------------------------
        // TEST 5: WRITING ONE ADDRESS PRESERVES OTHERS
        // --------------------------------------------

        read_memory(8'd20, 16'hBBBB);
        read_memory(8'd30, 16'hCCCC);

        // --------------------------------------------
        // FINAL RESULT
        // --------------------------------------------

        $display("-----------------------------------");
        $display("DATA MEMORY TESTS PASSED");
        $display("-----------------------------------");

        $finish;

    end

endmodule

