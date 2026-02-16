`timescale 1ns / 1ps

module Mux_wo_latch(

    input wire a,
    input wire b,
    input wire sel,
    output reg y

    );
    
    always @(*) begin
        if(sel)
            y=a;
        else y=b;
    end
endmodule
//or we can use case statement and use default to eliminate the latch
//if we use if and dont use else or if we use case statement without the default then the synthesizer creates a latch