
# Altrion Internship Week 3 - Self-Checking Testbench

## Project Title
Self-Checking Testbench for a 4-bit ALU Using Verilog HDL

## Objective
To verify the correctness of a 4-bit Arithmetic Logic Unit (ALU) using an automated testbench and an independent reference model.

## Tools Used
- EDA Playground
- Icarus Verilog Simulator
- EPWave
- Verilog HDL
- GitHub

## ALU Operations

| Opcode | Operation |
|--------|-----------|
| 000 | ADD |
| 001 | SUB |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | Logical Left Shift |
| 110 | Logical Right Shift |
| 111 | Default Result 0 |

## Inputs and Outputs

### Inputs
- a: 4-bit input operand
- b: 4-bit input operand
- opcode: 3-bit operation selector

### Outputs
- result: 4-bit ALU output
- zero: 1 when result is zero
- carry: Carry-out for addition, no-borrow indication for subtraction, shifted-out bit for shift operations
- overflow: Signed overflow flag for arithmetic operations

## Project Files

- design.sv: ALU hardware design
- testbench.sv: Automated self-checking testbench
- README.md: Project documentation
- waveform.png: EPWave simulation waveform screenshot

## Working Principle

The testbench generates input values for a, b, and opcode.

An independent reference model calculates the expected output for each operation.

The actual ALU output is compared against the expected result and flags.

If any mismatch occurs, the testbench displays a FAIL message and increments the error counter.

At the end of simulation, the testbench displays the total number of tests, errors, and final PASS or FAIL status.

## Test Coverage

The ALU has:
- 16 possible values of input a
- 16 possible values of input b
- 8 possible opcode values

Total unique combinations:

16 × 16 × 8 = 2048

The testbench checks all 2048 combinations.

## Simulation Steps

1. Open EDA Playground.
2. Select Icarus Verilog.
3. Place design.sv in the Design pane.
4. Place testbench.sv in the Testbench pane.
5. Click Run.
6. Check the simulation log for errors and PASS status.
7. Open EPWave to inspect signal transitions.
8. Save the waveform screenshot as waveform.png.

## Expected Result

TOTAL TESTS = 2048
ERRORS = 0
FINAL RESULT: ALL TESTS PASSED!

## Conclusion

The self-checking testbench automatically verifies the ALU operations against a reference model and detects mismatches. The complete input and opcode combinations are tested to improve verification confidence.

## Author

Name: Akilandeshwari S

Internship: Altrion VLSI Week 3
