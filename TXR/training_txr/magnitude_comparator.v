`timescale 1ns / 1ps


module magnitude_comparator(
    input wire [3:0] a,
    input wire [3:0] b,
    output  wire lt,
    output  wire gt,
    output wire eq

    );
    assign lt=(a<b);
    assign gt=(a>b);
    assign eq=(a==b);
        
endmodule
