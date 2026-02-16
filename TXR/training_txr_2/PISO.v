`timescale 1ns / 1ps

module PISO(
    input wire clk,
    input wire rst,
    input wire load,
    input wire [3:0]pdata,
    output wire dout

    );
    reg [3:0]shiftreg;
    
    always @(posedge clk or negedge rst) begin
        if(!rst) shiftreg<=4'b0;
        else if(load)
            shiftreg<=pdata;
        else 
            shiftreg <= {shiftreg[2:0],1'b0};
    end
    assign dout = shiftreg[3];
endmodule
