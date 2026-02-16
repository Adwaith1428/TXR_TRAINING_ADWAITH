`timescale 1ns / 1ps

module UART_Top(
    input wire clk,      // 1MHz System Clock
    input wire rst,      // Reset
    
    input wire newd,     // Trigger for Transmitter
    
    input [7:0] tx_data, // Data to send
    input wire rx,
    output [7:0] rx_data, // Data received by RX
    output donetx,       // High when TX is done
    output tx,
    output donerx       // High when RX is finished
    );

    // Internal wire to connect TX to RX
    

    // 1. Instantiate Transmitter
    UART_Tx transmitter (
        .clk(clk),
        .rst(rst),
        .newd(newd),
        .tx_data(tx_data),
        .donetx(donetx),
        .tx(tx)        // TX drives the line
    );

    // 2. Instantiate Receiver
    UART_Rx receiver (
        .clk(clk),
        .rst(rst),
        .rx(rx),       // RX listens to the TX line
        .donerx(donerx),
        .rx_data(rx_data)
    );

endmodule
