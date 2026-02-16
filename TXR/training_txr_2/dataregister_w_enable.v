`timescale 1ns / 1ps

module dataregister_w_enable(
    input wire clk,
    input wire rst,
    input wire en,
    input wire [3:0]d,
    output reg [3:0]q
    );
    always @(posedge clk) begin
        if(rst)
            q<=1'b0;
        else if(en)
            q<=d;
    end
endmodule
