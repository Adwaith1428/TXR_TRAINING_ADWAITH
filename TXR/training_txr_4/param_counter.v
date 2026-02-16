`timescale 1ns / 1ps

module param_counter #(
    parameter N =8,
    parameter max_val=255
)
(
    input wire clk,
    input wire rst,
    input wire en,
    input wire load,
    input [N-1:0]load_val,
    output reg [N-1:0]count,
    output wire max_tick
    );
    
    always @(posedge clk) begin
        if(rst) begin
            count<=0;
        end
        else if(load) begin
            count<=load_val;
        end
        else if(en) begin
            if(count == max_val)
                count<=0;
            else count<= count+1;
        end
    end
    
    assign max_tick = (count== max_val);
        
        
            
endmodule
