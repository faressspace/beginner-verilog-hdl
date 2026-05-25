// 4-bit Parallel Register
// Loads 4-bit data on rising clock edge
// Synchronous reset clears all bits to 0
// load=1 → capture D inputs
// load=0 → hold current value

module register_4bit (
    input  wire       clk,
    input  wire       rst,
    input  wire       load,
    input  wire [3:0] d,
    output reg  [3:0] q
);
    always @(posedge clk) begin
        if (rst)
            q <= 4'b0000;
        else if (load)
            q <= d;
        // else: hold
    end
endmodule
