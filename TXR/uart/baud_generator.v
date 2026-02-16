`timescale 1ns / 1ps

module baud_generator #(
    parameter smclk = 1_000_000,           //1MHz
    parameter baud = 9600
)(
    input wire clk,
    input wire rst,
    output reg uclk
    );
    
    localparam integer clkcount= smclk/baud;
    localparam integer bitsize = $clog2(clkcount/2);
    
    reg [bitsize:0]count;
    
    always @(posedge clk) begin
        if(rst) begin
            count<=0;
            uclk<=0;
        end
        else if(count<clkcount/2) begin
            count<=count+1;
        end
        else begin
            count<=0;
            uclk<=~uclk;
        end
    end
endmodule
