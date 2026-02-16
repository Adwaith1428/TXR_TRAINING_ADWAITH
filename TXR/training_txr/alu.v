`timescale 1ns / 1ps


module alu(
    input wire [3:0]a,
    input wire [3:0]b,
    input wire [1:0]opcode,
    output reg [4:0]result

    );
    
    always @(*) begin
        case(opcode)
            2'b00: result = a+b;
            2'b01: result = a-b;
            2'b10: result = a&b;
            2'b11: result = a|b;
            default: result = 5'b0;
        endcase
    end
endmodule
