module Downcounter_w_load(
    input wire clk,
    input wire rst,
    input wire load,
    input wire [3:0] loadval,
    output reg [3:0] count 
    );
    
    always @(posedge clk or negedge rst) begin
        if(!rst) 
            count <= 4'b0000;
        else if(load)
            count <= loadval;
        else
            count <= count - 1'b1;
    end
endmodule                                                          