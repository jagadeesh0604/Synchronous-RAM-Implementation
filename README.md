# Synchronous RAM Design

## Project Overview
This project focuses on the implementation and verification of a **Synchronous Random Access Memory (RAM)** module using Verilog. [cite_start]Developed during my VLSI Internship at **CODTECH IT Solutions**, this module demonstrates basic memory operations including synchronous writing and reading.

## Features
- **Memory Size:** 16 locations x 8-bit word length.
- **Synchronous Logic:** All operations are triggered by the rising edge of the clock signal.
- **Control Signal:** Uses a `Write Enable (we)` signal to toggle between Read and Write modes.

## Deliverables
1. **`design.sv`**: The Verilog RTL code for the RAM module.
2. **`testbench.sv`**: A testbench to simulate memory read/write cycles.
3. **`ram_waves.vcd`**: Waveform dump file.
4. **`waves.png`**: Simulation result screenshot.

## Simulation Analysis
![RAM Simulation Waveform](Output.png)

- **Write Cycle:** When `we = 1`, the input data (e.g., `0xAA`) is stored at the provided address.
- **Read Cycle:** When `we = 0`, the output `data_out` reflects the value previously stored at that address on the next clock edge.

## Conclusion
The Synchronous RAM successfully demonstrates stable data storage and retrieval, fulfilling the requirements for Task 2 of the internship.
