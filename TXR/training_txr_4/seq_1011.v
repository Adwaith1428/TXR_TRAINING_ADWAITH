module seq_1011(
    input clk,
    input rst,
    input din,
    output reg detected
);

typedef enum reg [2:0] {S0,S1,S2,S3,S4} state_t;
state_t state, next;

always @(posedge clk)
    if (rst) state <= S0;
    else     state <= next;

always @(*) begin
    detected = 0;
    case (state)
        S0: next = din ? S1 : S0;
        S1: next = din ? S1 : S2;
        S2: next = din ? S3 : S0;
        S3: begin
                if (din) begin
                    next = S4;
                    detected = 1;
                end else
                    next = S2;
            end
        S4: next = din ? S1 : S2;
        default: next = S0;
    endcase
end

endmodule
