`timescale 1ns / 1ps

module clockdivider_2(
    input wire clk,
    input wire rst,
    output reg clk_2 = 0
    );
    
    always @(posedge clk) begin
        if(rst)
            clk_2 <= 1'b0;
        else
            clk_2 <= ~clk_2;
    end
endmodule
