// 2-to-1 Multiplexer
// Selects one of two inputs based on select signal
// sel=0 → output is a
// sel=1 → output is b

module mux_2to1 (
    input  wire a,
    input  wire b,
    input  wire sel,
    output wire y
);
    assign y = sel ? b : a;
endmodule
