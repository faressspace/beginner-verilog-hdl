// XOR Gate
// Output Y is HIGH when inputs A and B are different

module xor_gate (
    input  wire a,
    input  wire b,
    output wire y
);
    assign y = a ^ b;
endmodule
