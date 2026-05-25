// JK Flip-Flop
// J=0,K=0 → Hold   J=1,K=0 → Set
// J=0,K=1 → Reset  J=1,K=1 → Toggle
// Synchronous active-high reset

module jk_flip_flop (
    input  wire clk,
    input  wire rst,
    input  wire j,
    input  wire k,
    output reg  q,
    output wire q_bar
);
    assign q_bar = ~q;

    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else begin
            case ({j, k})
                2'b00: q <= q;      // Hold
                2'b01: q <= 1'b0;   // Reset
                2'b10: q <= 1'b1;   // Set
                2'b11: q <= ~q;     // Toggle
            endcase
        end
    end
endmodule
