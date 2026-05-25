`timescale 1ns/1ps

// Testbench for all basic logic gates
// Run: iverilog -o sim tb_gates.v and_gate.v or_gate.v not_gate.v nand_gate.v nor_gate.v xor_gate.v
//      vvp sim
//      gtkwave dump.vcd

module tb_gates;

    reg  a, b;
    wire and_y, or_y, not_y, nand_y, nor_y, xor_y;

    // Instantiate all gates
    and_gate  u_and  (.a(a), .b(b), .y(and_y));
    or_gate   u_or   (.a(a), .b(b), .y(or_y));
    not_gate  u_not  (.a(a),        .y(not_y));
    nand_gate u_nand (.a(a), .b(b), .y(nand_y));
    nor_gate  u_nor  (.a(a), .b(b), .y(nor_y));
    xor_gate  u_xor  (.a(a), .b(b), .y(xor_y));

    // Dump waveforms
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_gates);
    end

    // Apply all input combinations
    initial begin
        $display("=== Logic Gates Truth Table ===");
        $display("A B | AND OR NOT NAND NOR XOR");
        $display("----|------------------------");

        a = 0; b = 0; #10;
        $display("%b %b |  %b   %b   %b    %b    %b   %b",
                 a, b, and_y, or_y, not_y, nand_y, nor_y, xor_y);

        a = 0; b = 1; #10;
        $display("%b %b |  %b   %b   %b    %b    %b   %b",
                 a, b, and_y, or_y, not_y, nand_y, nor_y, xor_y);

        a = 1; b = 0; #10;
        $display("%b %b |  %b   %b   %b    %b    %b   %b",
                 a, b, and_y, or_y, not_y, nand_y, nor_y, xor_y);

        a = 1; b = 1; #10;
        $display("%b %b |  %b   %b   %b    %b    %b   %b",
                 a, b, and_y, or_y, not_y, nand_y, nor_y, xor_y);

        $display("=== Simulation Complete ===");
        $finish;
    end

endmodule
