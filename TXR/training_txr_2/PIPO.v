`timescale 1ns / 1ps


module PIPO(
    input wire clk,
    input wire rst,
    input wire [3:0]din,
    output reg [3:0]dout

    );
    
    always @(posedge clk or negedge rst) begin
        if(!rst) dout <= 4'b0;
        else
            dout <= din;
    end
endmodule
