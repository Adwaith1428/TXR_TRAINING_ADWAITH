module universal_shift_reg(
    input clk,
    input rst,
    input [1:0] mode,      // 00=hold, 01=shift right, 10=shift left, 11=parallel load
    input [3:0] pdata,
    input sin_left,
    input sin_right,
    output reg [3:0] q
);

always @(posedge clk) begin
    if (rst)
        q <= 4'b0;
    else begin
        case (mode)
            2'b00: q <= q;
            2'b01: q <= {sin_left, q[3:1]};
            2'b10: q <= {q[2:0], sin_right};
            2'b11: q <= pdata;
        endcase
    end
end

endmodule
