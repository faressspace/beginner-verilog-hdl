// NAND Gate
// Output Y is LOW only when both inputs A and B are HIGH

module nand_gate (
    input  wire a,
    input  wire b,
    output wire y
);
    assign y = ~(a & b);
endmodule
