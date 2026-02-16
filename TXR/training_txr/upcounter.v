`timescale 1ns / 1ps


module upcounter(
    input wire clk,
    input wire rst,
    output reg [3:0]count
    );
    
    always@(posedge clk or negedge rst) begin
        if(!rst) 
            count<=4'b0000;
        else
            count<= count+1'b1;
    end
endmodule
