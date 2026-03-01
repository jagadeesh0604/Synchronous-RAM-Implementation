// Synchronous RAM Design
// Target: 16 locations x 8-bit width
module sync_ram(
    input clk,           // Clock signal for synchronization
    input we,            // Write Enable: 1 = Write, 0 = Read
    input [3:0] addr,    // 4-bit address for 16 locations
    input [7:0] data_in, // 8-bit input data
    output reg [7:0] data_out // 8-bit output data
);

    // Internal memory array (16 rows, 8 bits wide)
    reg [7:0] ram_block [15:0];

    // Synchronous Read/Write Logic
    always @(posedge clk) begin
        if (we) begin
            // Write operation: Save input data to the specified address
            ram_block[addr] <= data_in; 
        end else begin
            // Read operation: Retrieve data from the specified address
            data_out <= ram_block[addr];
        end
    end

endmodule