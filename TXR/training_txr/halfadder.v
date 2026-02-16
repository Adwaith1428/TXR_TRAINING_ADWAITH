module halfadder(
    input wire a,
    input wire b,
    output wire s, // Changed to wire
    output wire c  // Changed to wire
    );
    
    // Using continuous assignments (simpler)
    assign s = a ^ b;
    assign c = a & b;

endmodule