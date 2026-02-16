`timescale 1ns / 1ps


module swapping(
    input wire clk,
    input wire rst,
    input wire swap,
    input wire [7:0] ain,
    input wire [7:0] bin,
    output reg [7:0]a,
    output reg [7:0]b
    );
    always @(posedge clk or negedge rst) begin
        if(!rst) begin
            a<=8'b0;
            b<=8'b0;
        end
        else if(swap) begin
            a<=b;
            b<=a;
        end
        else begin
            a<=ain;
            b<=bin;
        end
    end
endmodule
