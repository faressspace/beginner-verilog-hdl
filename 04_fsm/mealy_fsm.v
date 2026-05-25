// Mealy FSM — Sequence Detector
// Detects the pattern "1011" in a serial bit stream
// Output is combinational (Mealy style: depends on state AND current input)
// Responds one cycle earlier than Moore equivalent

module mealy_fsm (
    input  wire clk,
    input  wire rst,
    input  wire in,
    output reg  detected   // combinational output
);
    localparam S0 = 2'd0,
               S1 = 2'd1,   // Got "1"
               S2 = 2'd2,   // Got "10"
               S3 = 2'd3;   // Got "101"

    reg [1:0] state, next_state;

    // State register
    always @(posedge clk or posedge rst) begin
        if (rst) state <= S0;
        else     state <= next_state;
    end

    // Next-state and output logic (Mealy: output computed combinationally)
    always @(*) begin
        detected   = 1'b0;
        next_state = S0;
        case (state)
            S0: begin next_state = in ? S1 : S0; end
            S1: begin next_state = in ? S1 : S2; end
            S2: begin next_state = in ? S3 : S0; end
            S3: begin
                if (in) begin
                    detected   = 1'b1;   // "1011" complete!
                    next_state = S1;     // overlap: last '1' starts new sequence
                end else begin
                    next_state = S0;
                end
            end
            default: next_state = S0;
        endcase
    end

endmodule
