`timescale 1ns/1ps

// Testbench for combinational circuits
// Run: iverilog -o sim tb_combinational.v half_adder.v full_adder.v ripple_carry_adder.v mux_2to1.v decoder_2to4.v comparator_4bit.v
//      vvp sim

module tb_combinational;

    // --- Half Adder ---
    reg  ha_a, ha_b;
    wire ha_sum, ha_carry;
    half_adder u_ha (.a(ha_a), .b(ha_b), .sum(ha_sum), .carry(ha_carry));

    // --- Full Adder ---
    reg  fa_a, fa_b, fa_cin;
    wire fa_sum, fa_cout;
    full_adder u_fa (.a(fa_a), .b(fa_b), .cin(fa_cin), .sum(fa_sum), .cout(fa_cout));

    // --- 4-bit Ripple Carry Adder ---
    reg  [3:0] rca_a, rca_b;
    reg        rca_cin;
    wire [3:0] rca_sum;
    wire       rca_cout;
    ripple_carry_adder u_rca (.a(rca_a), .b(rca_b), .cin(rca_cin), .sum(rca_sum), .cout(rca_cout));

    // --- 2-to-1 MUX ---
    reg  mux_a, mux_b, mux_sel;
    wire mux_y;
    mux_2to1 u_mux (.a(mux_a), .b(mux_b), .sel(mux_sel), .y(mux_y));

    // --- 2-to-4 Decoder ---
    reg  [1:0] dec_in;
    reg        dec_en;
    wire [3:0] dec_out;
    decoder_2to4 u_dec (.in(dec_in), .en(dec_en), .out(dec_out));

    // --- 4-bit Comparator ---
    reg  [3:0] cmp_a, cmp_b;
    wire       cmp_eq, cmp_gt, cmp_lt;
    comparator_4bit u_cmp (.a(cmp_a), .b(cmp_b), .eq(cmp_eq), .gt(cmp_gt), .lt(cmp_lt));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_combinational);

        // ---- Half Adder ----
        $display("\n=== Half Adder ===");
        $display("A B | SUM CARRY");
        ha_a=0; ha_b=0; #5; $display("%b %b |  %b    %b", ha_a, ha_b, ha_sum, ha_carry);
        ha_a=0; ha_b=1; #5; $display("%b %b |  %b    %b", ha_a, ha_b, ha_sum, ha_carry);
        ha_a=1; ha_b=0; #5; $display("%b %b |  %b    %b", ha_a, ha_b, ha_sum, ha_carry);
        ha_a=1; ha_b=1; #5; $display("%b %b |  %b    %b", ha_a, ha_b, ha_sum, ha_carry);

        // ---- Full Adder ----
        $display("\n=== Full Adder ===");
        $display("A B CIN | SUM COUT");
        fa_a=0; fa_b=0; fa_cin=0; #5; $display("%b %b  %b  |  %b    %b", fa_a, fa_b, fa_cin, fa_sum, fa_cout);
        fa_a=1; fa_b=0; fa_cin=1; #5; $display("%b %b  %b  |  %b    %b", fa_a, fa_b, fa_cin, fa_sum, fa_cout);
        fa_a=1; fa_b=1; fa_cin=1; #5; $display("%b %b  %b  |  %b    %b", fa_a, fa_b, fa_cin, fa_sum, fa_cout);

        // ---- Ripple Carry Adder ----
        $display("\n=== 4-bit Ripple Carry Adder ===");
        rca_a=4'd5;  rca_b=4'd3;  rca_cin=0; #10;
        $display("5 + 3 = %0d (cout=%b)", rca_sum, rca_cout);
        rca_a=4'd15; rca_b=4'd1;  rca_cin=0; #10;
        $display("15 + 1 = %0d (cout=%b)", rca_sum, rca_cout);
        rca_a=4'd9;  rca_b=4'd7;  rca_cin=1; #10;
        $display("9 + 7 + cin1 = %0d (cout=%b)", rca_sum, rca_cout);

        // ---- MUX ----
        $display("\n=== 2-to-1 MUX ===");
        mux_a=0; mux_b=1; mux_sel=0; #5; $display("sel=0: y=%b (expect 0)", mux_y);
        mux_a=0; mux_b=1; mux_sel=1; #5; $display("sel=1: y=%b (expect 1)", mux_y);

        // ---- Decoder ----
        $display("\n=== 2-to-4 Decoder ===");
        dec_en=1;
        dec_in=2'b00; #5; $display("in=00: out=%b", dec_out);
        dec_in=2'b01; #5; $display("in=01: out=%b", dec_out);
        dec_in=2'b10; #5; $display("in=10: out=%b", dec_out);
        dec_in=2'b11; #5; $display("in=11: out=%b", dec_out);
        dec_en=0; dec_in=2'b10; #5; $display("en=0 : out=%b (disabled)", dec_out);

        // ---- Comparator ----
        $display("\n=== 4-bit Comparator ===");
        cmp_a=4'd7;  cmp_b=4'd7;  #5; $display("7 vs 7  | eq=%b gt=%b lt=%b", cmp_eq, cmp_gt, cmp_lt);
        cmp_a=4'd10; cmp_b=4'd5;  #5; $display("10 vs 5 | eq=%b gt=%b lt=%b", cmp_eq, cmp_gt, cmp_lt);
        cmp_a=4'd3;  cmp_b=4'd12; #5; $display("3 vs 12 | eq=%b gt=%b lt=%b", cmp_eq, cmp_gt, cmp_lt);

        $display("\n=== All Combinational Tests Complete ===");
        $finish;
    end

endmodule
