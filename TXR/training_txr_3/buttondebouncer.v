`timescale 1ns / 1ps

module buttondebouncer(
    input wire clk,
    input wire rst,
    input wire noisybit,
    output reg cleanbit

    );
    reg [5:0] count;
    reg bit_sync;
    
    always @(posedge clk) begin    //synchronizing to clk
        bit_sync <= noisybit;
    end
    
    always @(posedge clk)begin    //stability checking
        if(rst) begin
            count <=0;
            cleanbit<=0;
        end
        else if(bit_sync == cleanbit) begin
            count <=0;
        end
        else begin
            count <=count+1;
            
            if(&count)
                cleanbit<=bit_sync;
        end
    end
            
endmodule
