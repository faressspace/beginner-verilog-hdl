// NOT Gate (Inverter)
// Output Y is the complement of input A

module not_gate (
    input  wire a,
    output wire y
);
    assign y = ~a;
endmodule
