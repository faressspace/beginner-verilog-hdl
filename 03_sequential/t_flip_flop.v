// T Flip-Flop (Toggle)
// T=0 → Hold state
// T=1 → Toggle output
// Synchronous active-high reset

module t_flip_flop (
    input  wire clk,
    input  wire rst,
    input  wire t,
    output reg  q,
    output wire q_bar
);
    assign q_bar = ~q;

    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else if (t)
            q <= ~q;
    end
endmodule
