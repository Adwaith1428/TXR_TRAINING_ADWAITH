`timescale 1ns / 1ps


module SRlatch_w_nor(
    input wire s,
    input wire r,
    input wire en,
    output reg q,
    output reg qn 
     );
     
     always @(*) begin
        if(en) begin
            q<= ~(r|qn);
            qn<= ~(s|q);
        end
     end
        
endmodule
