`timescale 1ns / 1ps

module Mux_2to1(
    input wire [1:0]in,
    input wire sel,
    output reg y

    );
    
    always @(*) begin
        y = sel? in[1] : in[0];
    end
endmodule
