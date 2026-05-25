// 4-bit Synchronous Up Counter
// Counts from 0 to 15, then wraps around
// en=0 → counter holds its value (pause)
// en=1 → counter increments each clock cycle
// Synchronous active-high reset

module counter_4bit (
    input  wire       clk,
    input  wire       rst,
    input  wire       en,
    output reg  [3:0] count,
    output wire       overflow   // HIGH for one cycle when count wraps 15→0
);
    assign overflow = (count == 4'hF) && en;

    always @(posedge clk) begin
        if (rst)
            count <= 4'b0000;
        else if (en)
            count <= count + 1'b1;
    end
endmodule
