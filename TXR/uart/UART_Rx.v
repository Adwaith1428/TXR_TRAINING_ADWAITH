`timescale 1ns / 1ps

module UART_Rx(
    input wire clk,
    input wire rst,
    input wire rx,
    output reg donerx,
    output reg [7:0]rx_data
    );
    
     wire uclk;
    
    
    baud_generator #(
    .smclk(1000000), 
    .baud(9600)
) bgen (
    .clk(clk),
    .rst(rst),
    .uclk(uclk)
);

    localparam idle = 1'b0;
    localparam start = 1'b1;
    
    reg state;
    integer count = 0;
    
    always@(posedge uclk or posedge rst) begin
        if(rst) begin
            rx_data<=0;
            donerx<=0;
            state<=idle;
        end
        else begin
            case(state)
                idle: begin
                    rx_data<=0;
                    donerx<=0;
                    if(rx==0) 
                        state<=start;
                    else 
                        state<=idle;
                 end
                 start: begin
                    if(count<8) begin
                        count<=count+1;
                        rx_data<= {rx,rx_data[7:1]};
                    end
                    else begin
                        count<=0;
                        donerx<=1;
                        state<=idle;
                    end
                end
                default:
                    state<=idle;
            endcase
        end
    end               
            
endmodule
