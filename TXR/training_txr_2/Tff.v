`timescale 1ns / 1ps

module Tff(
    input wire clk,
    input wire rst,
    input wire t,
    output reg q
    );
    always @(posedge clk or negedge rst) begin
        if(!rst)
            q<=0;
         else if(t)
            q<=~q;
    end
            
endmodule
