`timescale 1ns / 1ps

module jk_ff_tb;

    reg clk, rst, j, k;
    wire q;

    // Instantiate DUT (Device Under Test)
    jk_ff uut(
        .clk(clk),
        .rst(rst),
        .j(j),
        .k(k),
        .q(q)
    );

    // Clock generation (10 ns period)
    always #5 clk = ~clk;

    initial
    begin 
        // Monitor signal values
        $monitor("Time=%0t rst=%b j=%b k=%b q=%b",
                 $time, rst, j, k, q);

        // Initialize signals
        clk = 0;
        rst = 1;
        j = 0;
        k = 0;

        // Apply reset
        #10 rst = 0;

        // Test cases
        j = 0; k = 0; #10; // Hold
        j = 0; k = 1; #10; // Reset
        j = 1; k = 0; #10; // Set
        j = 1; k = 1; #20; // Toggle twice

        $finish;
    end
endmodule
