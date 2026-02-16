`timescale 1ns / 1ps


module SIPO( 
    input wire clk,
    input wire rst,
    input wire din,
    output reg [3:0]dout

    );
    
    always @(posedge clk or negedge rst) begin
        if(!rst) dout<=4'b0;
        else 
            dout<= {din,dout[3:1]};
    end
   
endmodule
