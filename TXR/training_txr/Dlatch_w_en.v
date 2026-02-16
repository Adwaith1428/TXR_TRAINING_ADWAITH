`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.02.2026 09:50:24
// Design Name: 
// Module Name: Dlatch_w_en
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Dlatch_w_en(
    input wire a,
    input wire en,
    output reg d
    );
    
    always @(*) begin
        if(en) d<=a;
        end
            
endmodule
