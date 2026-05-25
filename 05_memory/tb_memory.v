`timescale 1ns/1ps

// Testbench for memory modules
// Run: iverilog -o sim tb_memory.v sram_8x8.v rom_8x8.v
//      vvp sim
//      gtkwave dump.vcd

module tb_memory;

    reg clk;
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_memory);
    end

    // ========== SRAM ==========
    reg        sram_we;
    reg  [2:0] sram_addr;
    reg  [7:0] sram_din;
    wire [7:0] sram_dout;
    sram_8x8 u_sram (.clk(clk), .we(sram_we), .addr(sram_addr),
                     .data_in(sram_din), .data_out(sram_dout));

    // ========== ROM ==========
    reg  [2:0] rom_addr;
    wire [7:0] rom_dout;
    rom_8x8 u_rom (.addr(rom_addr), .data_out(rom_dout));

    integer i;

    initial begin
        sram_we = 0; sram_addr = 0; sram_din = 0;

        // ---- Write to SRAM ----
        $display("\n=== SRAM: Writing 8 locations ===");
        sram_we = 1;
        for (i = 0; i < 8; i = i + 1) begin
            sram_addr = i;
            sram_din  = i * 16 + i;   // 0x00, 0x11, 0x22, ...
            @(posedge clk); #1;
            $display("Write → addr=%0d  data=0x%02X", sram_addr, sram_din);
        end

        // ---- Read back from SRAM ----
        $display("\n=== SRAM: Reading back 8 locations ===");
        sram_we = 0;
        for (i = 0; i < 8; i = i + 1) begin
            sram_addr = i;
            @(posedge clk); #1;
            $display("Read  → addr=%0d  data=0x%02X", sram_addr, sram_dout);
        end

        // ---- Overwrite one location ----
        $display("\n=== SRAM: Overwrite addr=3 with 0xAB ===");
        sram_we = 1; sram_addr = 3; sram_din = 8'hAB;
        @(posedge clk); #1;
        sram_we = 0; sram_addr = 3;
        @(posedge clk); #1;
        $display("Read addr=3 → 0x%02X (expect 0xAB)", sram_dout);

        // ---- ROM Readout ----
        $display("\n=== ROM: Square values (addr 0-7) ===");
        $display("addr | value (addr²)");
        $display("-----|-------------");
        for (i = 0; i < 8; i = i + 1) begin
            rom_addr = i; #1;
            $display("  %0d  |  %0d", rom_addr, rom_dout);
        end

        $display("\n=== All Memory Tests Complete ===");
        $finish;
    end

endmodule
