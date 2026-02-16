`timescale 1ns / 1ps


module edge_detection(
    input wire clk,
    input wire rst,
    input wire sig,
    output reg pulse
    
    );
    
    reg sigd = 0;
    always @(posedge clk or negedge rst) begin
        if(!rst) begin
            pulse<=1'b0;
            sigd<=1'b0;
        end
        else begin
            sigd<=sig;
            pulse<= sig & ~sigd;
        end
   end     
            
            
endmodule  


