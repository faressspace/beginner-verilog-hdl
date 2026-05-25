// 4-bit Magnitude Comparator
// Compares two 4-bit unsigned numbers A and B
// Outputs: eq (A==B), gt (A>B), lt (A<B)

module comparator_4bit (
    input  wire [3:0] a,
    input  wire [3:0] b,
    output wire       eq,
    output wire       gt,
    output wire       lt
);
    assign eq = (a == b);
    assign gt = (a >  b);
    assign lt = (a <  b);
endmodule
