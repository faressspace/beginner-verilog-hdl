// ROM — 8 words × 8 bits (Read-Only Memory)
// Contents are fixed at synthesis/elaboration time
// Asynchronous read: output changes immediately with address (no clock needed)
//
// Pre-loaded with a simple lookup table (e.g. square values 0²–7²)

module rom_8x8 (
    input  wire [2:0] addr,
    output reg  [7:0] data_out
);
    // ROM contents — modify this table to change stored data
    // Index:  0    1    2    3    4    5    6    7
    // Value:  0²   1²   2²   3²   4²   5²   6²   7²
    always @(*) begin
        case (addr)
            3'd0: data_out = 8'd0;    //  0
            3'd1: data_out = 8'd1;    //  1
            3'd2: data_out = 8'd4;    //  4
            3'd3: data_out = 8'd9;    //  9
            3'd4: data_out = 8'd16;   // 16
            3'd5: data_out = 8'd25;   // 25
            3'd6: data_out = 8'd36;   // 36
            3'd7: data_out = 8'd49;   // 49
            default: data_out = 8'hFF;
        endcase
    end

endmodule
