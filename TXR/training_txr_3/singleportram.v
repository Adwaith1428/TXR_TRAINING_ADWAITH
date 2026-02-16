`timescale 1ns / 1ps

module singleportram(
    input wire clk,
    input wire [3:0]addr,
    input wire we,
    input wire [7:0]din,
    output reg [7:0]dout
    );
    reg [7:0]ram[0:15];
    always @(posedge clk) begin
        if(we)
            ram[addr] <= din;
        dout<= ram[addr];
    end    
endmodule
