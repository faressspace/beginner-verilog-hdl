// NOR Gate
// Output Y is HIGH only when both inputs A and B are LOW

module nor_gate (
    input  wire a,
    input  wire b,
    output wire y
);
    assign y = ~(a | b);
endmodule
