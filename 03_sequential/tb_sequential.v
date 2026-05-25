`timescale 1ns/1ps

// Testbench for sequential circuits
// Run: iverilog -o sim tb_sequential.v d_flip_flop.v jk_flip_flop.v t_flip_flop.v register_4bit.v counter_4bit.v
//      vvp sim
//      gtkwave dump.vcd

module tb_sequential;

    reg clk, rst;

    // Clock: 10ns period (100 MHz)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_sequential);
    end

    // ========== D Flip-Flop ==========
    reg  dff_d;
    wire dff_q, dff_qbar;
    d_flip_flop u_dff (.clk(clk), .rst(rst), .d(dff_d), .q(dff_q), .q_bar(dff_qbar));

    // ========== JK Flip-Flop ==========
    reg  jk_j, jk_k;
    wire jk_q, jk_qbar;
    jk_flip_flop u_jk (.clk(clk), .rst(rst), .j(jk_j), .k(jk_k), .q(jk_q), .q_bar(jk_qbar));

    // ========== T Flip-Flop ==========
    reg  t_t;
    wire t_q, t_qbar;
    t_flip_flop u_tff (.clk(clk), .rst(rst), .t(t_t), .q(t_q), .q_bar(t_qbar));

    // ========== 4-bit Register ==========
    reg        reg_load;
    reg  [3:0] reg_d;
    wire [3:0] reg_q;
    register_4bit u_reg (.clk(clk), .rst(rst), .load(reg_load), .d(reg_d), .q(reg_q));

    // ========== 4-bit Counter ==========
    reg  ctr_en;
    wire [3:0] ctr_count;
    wire ctr_ov;
    counter_4bit u_ctr (.clk(clk), .rst(rst), .en(ctr_en), .count(ctr_count), .overflow(ctr_ov));

    integer i;

    initial begin
        rst = 1; dff_d = 0; jk_j = 0; jk_k = 0; t_t = 0;
        reg_load = 0; reg_d = 0; ctr_en = 0;
        @(posedge clk); #1;
        rst = 0;

        // --- D Flip-Flop ---
        $display("\n=== D Flip-Flop ===");
        dff_d = 1; @(posedge clk); #1; $display("D=1 → Q=%b", dff_q);
        dff_d = 0; @(posedge clk); #1; $display("D=0 → Q=%b", dff_q);
        dff_d = 1; @(posedge clk); #1; $display("D=1 → Q=%b", dff_q);

        // --- JK Flip-Flop ---
        $display("\n=== JK Flip-Flop ===");
        jk_j=0; jk_k=0; @(posedge clk); #1; $display("J=0 K=0 → Q=%b (hold)", jk_q);
        jk_j=1; jk_k=0; @(posedge clk); #1; $display("J=1 K=0 → Q=%b (set)", jk_q);
        jk_j=0; jk_k=1; @(posedge clk); #1; $display("J=0 K=1 → Q=%b (reset)", jk_q);
        jk_j=1; jk_k=1; @(posedge clk); #1; $display("J=1 K=1 → Q=%b (toggle from 0)", jk_q);
        jk_j=1; jk_k=1; @(posedge clk); #1; $display("J=1 K=1 → Q=%b (toggle from 1)", jk_q);

        // --- T Flip-Flop ---
        $display("\n=== T Flip-Flop ===");
        t_t = 1;
        repeat(4) begin
            @(posedge clk); #1;
            $display("T=1 → Q=%b (toggles)", t_q);
        end
        t_t = 0; @(posedge clk); #1; $display("T=0 → Q=%b (holds)", t_q);

        // --- 4-bit Register ---
        $display("\n=== 4-bit Register ===");
        reg_d = 4'b1010; reg_load = 1; @(posedge clk); #1;
        $display("Load 1010 → Q=%b", reg_q);
        reg_d = 4'b0101; reg_load = 0; @(posedge clk); #1;
        $display("load=0, D=0101 → Q=%b (held)", reg_q);
        reg_load = 1; @(posedge clk); #1;
        $display("Load 0101 → Q=%b", reg_q);

        // --- 4-bit Counter ---
        $display("\n=== 4-bit Counter (20 cycles) ===");
        ctr_en = 1;
        for (i = 0; i < 20; i = i + 1) begin
            @(posedge clk); #1;
            $display("count=%0d %s", ctr_count, ctr_ov ? "<-- OVERFLOW" : "");
        end

        $display("\n=== All Sequential Tests Complete ===");
        $finish;
    end

endmodule
