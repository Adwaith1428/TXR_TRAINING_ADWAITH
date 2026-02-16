`timescale 1ns / 1ps

module UART_Tx(
    input wire clk,
    input wire rst,
    input wire newd,      
    input [7:0] tx_data,
    output reg donetx,
    output reg tx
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
    localparam transfer = 1'b1;

    reg state;
    reg [7:0] din;
    integer count = 0;

    always @(posedge uclk or posedge rst) begin
        if(rst) begin
            state <= idle;
            tx <= 1'b1;       
            donetx <= 1'b0;
            count <= 0;
            din <= 8'b0;
        end
        else begin
            case(state) 
                idle: begin
                    donetx <= 0;
                    tx <= 1'b1;
                    count <= 0;
                    
                    if(newd) begin
                        state <= transfer;
                        din <= tx_data;
                        tx <= 1'b0;   
                    end
                end
                
                transfer: begin
                    if(count < 8) begin
                        
                        tx <= din[count];
                        count <= count + 1;
                        state <= transfer;
                    end
                    else begin
                        count<=0;
                        tx <= 1'b1;
                        donetx <= 1'b1;
                        state <= idle;
                    end
                end
                
                default: state <= idle;
            endcase
        end
    end

endmodule
