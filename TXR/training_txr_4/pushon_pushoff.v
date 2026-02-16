`timescale 1ns / 1ps

module pushon_pushoff(
    input wire clk,
    input wire rst,
    input wire button,
    output reg q
    );
    
    reg button_d;
    
    always @(posedge clk or negedge rst) begin
        if(!rst) begin
            button_d <=0;
            q<=0;
        end
        else begin
            button_d<=button;
            if(button & ~button_d)
                q<=~q;
        end
    end
            
endmodule
