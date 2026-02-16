`timescale 1ns / 1ps

module fulladder(
    input wire e,    
    input wire f,    
    input wire g,    
    output wire sum,
    output wire carry
    );

    
    wire s1, c1, c2;

   
    halfadder h1(e, f, s1, c1);
    halfadder h2(s1, g, sum, c2);

    
    or or1(carry, c1, c2);

endmodule