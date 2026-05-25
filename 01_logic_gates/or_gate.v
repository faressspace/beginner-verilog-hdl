// OR Gate
// Output Y is HIGH when at least one input is HIGH

module or_gate (
    input  wire a,
    input  wire b,
    output wire y
);
    assign y = a | b;
endmodule
