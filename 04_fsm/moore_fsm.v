// Moore FSM — Sequence Detector
// Detects the pattern "1011" in a serial bit stream
// Output is registered (Moore style: output depends only on current state)
// detected goes HIGH for one clock cycle when pattern is found

module moore_fsm (
    input  wire clk,
    input  wire rst,
    input  wire in,
    output reg  detected
);
    // State encoding
    localparam S0 = 3'd0,   // Idle / initial
               S1 = 3'd1,   // Got "1"
               S2 = 3'd2,   // Got "10"
               S3 = 3'd3,   // Got "101"
               S4 = 3'd4;   // Got "1011" → DETECTED

    reg [2:0] state, next_state;

    // State register
    always @(posedge clk or posedge rst) begin
        if (rst) state <= S0;
        else     state <= next_state;
    end

    // Next-state logic
    always @(*) begin
        case (state)
            S0: next_state = in ? S1 : S0;
            S1: next_state = in ? S1 : S2;
            S2: next_state = in ? S3 : S0;
            S3: next_state = in ? S4 : S0;
            S4: next_state = in ? S1 : S0;   // overlap allowed
            default: next_state = S0;
        endcase
    end

    // Output logic (Moore: depends only on state)
    always @(posedge clk or posedge rst) begin
        if (rst) detected <= 1'b0;
        else     detected <= (next_state == S4);
    end

endmodule
