// AND Gate
// Output Y is HIGH only when both inputs A and B are HIGH

module and_gate (
    input  wire a,
    input  wire b,
    output wire y
);
    assign y = a & b;
endmodule
