module mac #(
    parameter N = 8
)(
    input clk,
    input rst,
    input en,
    input [N-1:0] A,
    input [N-1:0] B,
    input [2*N:0] C,
    output reg [2*N:0] Y
);

always @(posedge clk) begin
    if (rst)
        Y <= 0;
    else if (en)
        Y <= (A * B) + C;
end

endmodule
