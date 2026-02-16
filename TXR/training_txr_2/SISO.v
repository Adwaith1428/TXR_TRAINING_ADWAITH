`timescale 1ns / 1ps


module SISO(
    input wire clk,
    input wire rst,
    input wire din,
    output wire dout
    

    );
    
    reg [3:0] shiftreg;
    always @(posedge clk or negedge rst) begin
        if(!rst) shiftreg <= 4'b0;
        else 
            shiftreg<= {shiftreg[2:0],din};
    end
    assign dout = shiftreg[3];
endmodule
