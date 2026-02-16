`timescale 1ns / 1ps


module Dff_sync_rst(
    input wire a,
    input wire en,
    input wire clk,
    input wire rst,
    output reg d
    );
    
    always @(posedge clk) begin
        if(!rst) begin
            if(en)begin
                d<=a;
            end
        end
        else
            d<=0;
            
    end
    
    
endmodule
