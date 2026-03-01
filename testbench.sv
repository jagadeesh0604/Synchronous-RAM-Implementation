module ram_tb;
    reg clk, we;
    reg [3:0] addr;
    reg [7:0] data_in;
    wire [7:0] data_out;

    // Instantiate the RAM module
    sync_ram dut (
        .clk(clk),
        .we(we),
        .addr(addr),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Clock generation (10ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // Setup for waveform generation in EDA Playground
        $dumpfile("ram_waves.vcd");
        $dumpvars(0, ram_tb);

        // --- Step 1: Write Data ---
        we = 1; addr = 4'h1; data_in = 8'hAA; #10; // Write AA to address 1
        we = 1; addr = 4'h2; data_in = 8'hBB; #10; // Write BB to address 2
        
        // --- Step 2: Read Data ---
        we = 0; addr = 4'h1; #10; // Read from address 1 (Expect AA)
        we = 0; addr = 4'h2; #10; // Read from address 2 (Expect BB)

        #10;
        $display("Simulation finished. Verify waveforms for correct data retrieval.");
        $finish;
    end
endmodule