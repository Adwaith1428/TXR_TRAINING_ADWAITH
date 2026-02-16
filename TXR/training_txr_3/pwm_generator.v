`timescale 1ns / 1ps

module pwm_generator(
    input wire clk,
    input wire rst,
    input wire [7:0]duty,
    output wire [7:0]pwm
    );
    reg [7:0]count;
    always @(posedge clk) begin
        if(rst) 
            count<=0;
        else 
            count<=count+1;
    end 
    assign pwm = (count<duty);
endmodule
