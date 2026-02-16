`timescale 1ns / 1ps


module initialized_ram(
    input wire clk,
    input wire we,
    input wire [7:0]din,
    input wire [3:0]addr,
    output reg [7:0]dout
    );
    reg [7:0]mem[0:15];
    
    initial begin
        $readmemh("mem_init.hex",mem);
    end
    
    always @(posedge clk) begin
        if(we)
            mem[addr]<=din;
        dout<= mem[addr];
    end
endmodule
