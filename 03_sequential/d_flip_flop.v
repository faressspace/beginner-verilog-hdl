// D Flip-Flop
// Captures input D on the rising edge of the clock
// Synchronous active-high reset

module d_flip_flop (
    input  wire clk,
    input  wire rst,    // synchronous reset
    input  wire d,
    output reg  q,
    output wire q_bar
);
    assign q_bar = ~q;

    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule
