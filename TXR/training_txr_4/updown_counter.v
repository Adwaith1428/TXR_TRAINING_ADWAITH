module updown_counter(
    input clk,
    input rst,
    input en,
    input up,
    input load,
    input [3:0] load_val,
    output reg [3:0] count
);

always @(posedge clk) begin
    if (rst)
        count <= 0;
    else if (load)
        count <= load_val;
    else if (en)
        count <= up ? count + 1 : count - 1;
end

endmodule