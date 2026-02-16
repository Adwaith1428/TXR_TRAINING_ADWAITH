`timescale 1ns / 1ps

module shiftregister(
    input wire clk,  // Added Clock
    input wire din,
    input wire rst,
    output reg a,
    output reg b,
    output reg c
    );
    
    always @(posedge clk or negedge rst) begin
        if(!rst) begin
            a <= 0;
            b <= 0;
            c <= 0;
        end
        else begin
            a <= din; // Stage 1
            b <= a;   // Stage 2
            c <= b;   // Stage 3
        end
    end
endmodule
