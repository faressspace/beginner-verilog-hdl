`timescale 1ns/1ps

// Testbench for FSM modules
// Run: iverilog -o sim tb_fsm.v moore_fsm.v mealy_fsm.v traffic_light_fsm.v
//      vvp sim
//      gtkwave dump.vcd

module tb_fsm;

    reg clk, rst;

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_fsm);
    end

    // ========== Moore FSM ==========
    reg  moore_in;
    wire moore_det;
    moore_fsm u_moore (.clk(clk), .rst(rst), .in(moore_in), .detected(moore_det));

    // ========== Mealy FSM ==========
    reg  mealy_in;
    wire mealy_det;
    mealy_fsm u_mealy (.clk(clk), .rst(rst), .in(mealy_in), .detected(mealy_det));

    // ========== Traffic Light ==========
    wire tl_red, tl_green, tl_yellow;
    traffic_light_fsm u_tl (.clk(clk), .rst(rst),
                             .red(tl_red), .green(tl_green), .yellow(tl_yellow));

    // Task: feed one bit to both FSMs
    task feed_bit;
        input b;
        begin
            moore_in = b;
            mealy_in = b;
            @(posedge clk); #1;
            $display("in=%b | Moore_det=%b  Mealy_det=%b", b, moore_det, mealy_det);
        end
    endtask

    integer i;

    initial begin
        rst = 1; moore_in = 0; mealy_in = 0;
        @(posedge clk); #1;
        rst = 0;

        // ---- Sequence Detectors (pattern: 1011) ----
        $display("\n=== Sequence Detector: looking for '1011' ===");
        $display("in  | Moore_det  Mealy_det");
        $display("----|--------------------");

        // Test sequence: 0 1 0 1 1 → should detect at last bit
        feed_bit(0);
        feed_bit(1);
        feed_bit(0);
        feed_bit(1);
        feed_bit(1);   // <-- detection here

        // Overlapping: 1 0 1 1 again
        $display("--- second pattern ---");
        feed_bit(1);
        feed_bit(0);
        feed_bit(1);
        feed_bit(1);   // <-- detection here

        // No match sequence
        $display("--- no-match sequence ---");
        feed_bit(1);
        feed_bit(1);
        feed_bit(0);
        feed_bit(0);
        feed_bit(1);

        // ---- Traffic Light ----
        $display("\n=== Traffic Light FSM (25 cycles) ===");
        $display("Cycle | RED GREEN YELLOW");
        $display("------|------------------");
        rst = 1; @(posedge clk); #1; rst = 0;
        for (i = 0; i < 25; i = i + 1) begin
            @(posedge clk); #1;
            $display("  %3d | %b    %b      %b", i, tl_red, tl_green, tl_yellow);
        end

        $display("\n=== All FSM Tests Complete ===");
        $finish;
    end

endmodule
