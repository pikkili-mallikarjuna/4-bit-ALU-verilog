# 4-bit ALU in Verilog

A 4-bit Arithmetic Logic Unit designed in Verilog and simulated in ModelSim.

## Operations
000 ADD | 001 SUB | 010 AND | 011 OR | 100 XOR | 101 NOT | 110 Shift Left | 111 Shift Right

## Outputs
- result: 4-bit output
- carry_out: carry (add) or borrow (subtract)
- zero: high when the result is 0

## Simulation
Tested with A = 10 and B = 6 for all 8 operations.

## Files
- alu.v: ALU design
- alutestbench.v: testbench
- testbench waveform.png: simulation waveform showing all 8 operations

## Tools
Verilog, ModelSim
