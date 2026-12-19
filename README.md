# Altrion Internship Week 2 - 4-bit ALU

## Objective
Design and simulate a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

## Opcode table
| Opcode | Operation |
|---|---|
| 000 | ADD: A + B |
| 001 | SUB: A - B using 2's complement |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | Logical left shift A by 1 |
| 110 | Logical right shift A by 1 |
| 111 | Reserved/default result 0 |

## Inputs and outputs
- a, b: 4-bit operands; opcode: 3-bit operation selector
- result: 4-bit output
- zero: 1 when result is zero
- carry: ADD carry-out; SUB carry=1 means no unsigned borrow; shift carry is shifted-out bit
- overflow: signed 4-bit ADD/SUB overflow

## Files
- design.sv: ALU RTL
- testbench.sv: test cases and VCD waveform dump
- waveform/waveform.png: add your actual EPWave screenshot here

## Simulation
1. Select Icarus Verilog in EDA Playground.
2. Put design.sv in the Design pane and testbench.sv in the Testbench pane.
3. Run and confirm ALL ALU TESTS PASSED! in the log.
4. Open EPWave; add a, b, opcode, result, zero, carry, overflow.
5. Save a screenshot as waveform.png in the waveform folder.

## Author
Name: ____________________
Internship: Altrion VLSI
Week: 2
