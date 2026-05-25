// Traffic Light Controller FSM
// Moore FSM with three states: RED → GREEN → YELLOW → RED ...
//
// Timing (assuming clk = 1 Hz):
//   RED    → 5 clock cycles
//   GREEN  → 4 clock cycles
//   YELLOW → 1 clock cycle
//
// Outputs: red, green, yellow (one-hot)

module traffic_light_fsm (
    input  wire clk,
    input  wire rst,
    output reg  red,
    output reg  green,
    output reg  yellow
);
    // State encoding
    localparam RED_S    = 2'd0,
               GREEN_S  = 2'd1,
               YELLOW_S = 2'd2;

    // Timing constants (cycles per phase)
    localparam RED_TIME    = 4'd5,
               GREEN_TIME  = 4'd4,
               YELLOW_TIME = 4'd1;

    reg [1:0] state;
    reg [3:0] timer;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state  <= RED_S;
            timer  <= RED_TIME - 1;
            red    <= 1'b1;
            green  <= 1'b0;
            yellow <= 1'b0;
        end else begin
            if (timer == 4'd0) begin
                // Transition to next state
                case (state)
                    RED_S: begin
                        state  <= GREEN_S;
                        timer  <= GREEN_TIME - 1;
                        red    <= 1'b0;
                        green  <= 1'b1;
                        yellow <= 1'b0;
                    end
                    GREEN_S: begin
                        state  <= YELLOW_S;
                        timer  <= YELLOW_TIME - 1;
                        red    <= 1'b0;
                        green  <= 1'b0;
                        yellow <= 1'b1;
                    end
                    YELLOW_S: begin
                        state  <= RED_S;
                        timer  <= RED_TIME - 1;
                        red    <= 1'b1;
                        green  <= 1'b0;
                        yellow <= 1'b0;
                    end
                    default: begin
                        state <= RED_S;
                        timer <= RED_TIME - 1;
                    end
                endcase
            end else begin
                timer <= timer - 1'b1;
            end
        end
    end

endmodule
