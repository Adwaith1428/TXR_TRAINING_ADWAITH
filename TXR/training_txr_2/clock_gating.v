`timescale 1ns / 1ps
//clock gating is basically a circuit where an enable signal at active edge of clock transfers the data from the input to output

module clock_gating(
    input wire clk,
    input wire rst,
    input wire d,
    input wire en,
    output reg q
    );
    
    always @(posedge clk) begin
        if(rst)
            q<=1'b0;
        else if(en)
            q<=d;
    end
endmodule
