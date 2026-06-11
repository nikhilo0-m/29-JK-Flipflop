`timescale 1ns / 1ps

module jk_ff(
    input clk,      // Clock input
    input rst,      // Active-high reset
    input j,        // J input
    input k,        // K input
    output reg q    // Output
);

    // Trigger on positive edge of clock or reset
    always @(posedge clk or posedge rst)
    begin
        // Reset condition
        if(rst)
            q <= 1'b0;

        // JK Flip-Flop operation
        else
            case({j,k})
                2'b00: q <= q;      // Hold previous state
                2'b01: q <= 1'b0;   // Reset
                2'b10: q <= 1'b1;   // Set
                2'b11: q <= ~q;     // Toggle

            endcase
    end

endmodule