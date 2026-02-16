`timescale 1ns / 1ps

module counter_rst_10(
    input wire clk,
    input wire rst,
    output reg [3:0]count
    );
    
    always @(posedge clk or negedge rst) begin
        if(!rst)
            count<=4'd10;
        else
            count <= count +1'b1;
    end
endmodule
