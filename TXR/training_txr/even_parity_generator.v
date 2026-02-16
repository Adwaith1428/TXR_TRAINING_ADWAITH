`timescale 1ns / 1ps


module even_parity_generator(
    input wire [7:0]a,
    output wire epg
    );
    assign epg = ^a;
endmodule
