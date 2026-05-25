// Synchronous SRAM — 8 words × 8 bits
// Single-port: one address for both read and write
//
// Write: we=1, on rising clock edge → mem[addr] ← data_in
// Read : we=0, on rising clock edge → data_out ← mem[addr]
//        (synchronous read — output updates one cycle after address)

module sram_8x8 (
    input  wire       clk,
    input  wire       we,         // write enable: 1=write, 0=read
    input  wire [2:0] addr,       // 3-bit address → 8 locations
    input  wire [7:0] data_in,
    output reg  [7:0] data_out
);
    // Memory array: 8 locations, each 8 bits wide
    reg [7:0] mem [0:7];

    // Initialize memory to zero
    integer i;
    initial begin
        for (i = 0; i < 8; i = i + 1)
            mem[i] = 8'h00;
    end

    always @(posedge clk) begin
        if (we) begin
            mem[addr] <= data_in;    // Write
            data_out  <= data_in;    // Write-through: output mirrors written data
        end else begin
            data_out  <= mem[addr];  // Read
        end
    end

endmodule
