`timescale 1ns / 1ps

module dff_w_en(
    input wire clk,
    input wire rst,
    input wire d,
    input wire en,
    output reg q
    );
    
    always @(posedge clk or negedge rst) begin
        if(!rst)
            q<=1'b0;
        else if(en)
            q<=d;
    end
endmodule
