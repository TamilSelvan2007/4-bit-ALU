# Week 3: Self-Checking Testbench for 4-bit ALU

## Overview

This project implements a self-checking testbench to verify the functionality of the 4-bit Arithmetic Logic Unit (ALU) developed in Week 2.

The testbench generates different input combinations, calculates the expected outputs using an independent reference model, and compares them against the actual outputs produced by the ALU.

The objective is to verify the ALU systematically and identify any mismatches between the expected and actual results.

## Objectives

- Understand the structure and operation of a self-checking testbench.
- Develop a reference model to calculate expected ALU outputs.
- Generate input combinations using nested `for` loops.
- Compare the DUT outputs with the expected outputs.
- Maintain PASS and FAIL counters.
- Display the final verification status.

## Testbench Architecture

The testbench consists of three major parts:

### 1. Design Under Test (DUT)

The ALU developed in Week 2 is instantiated inside the testbench.

The inputs are:
- `A`: 4-bit input operand.
- `B`: 4-bit input operand.
- `OPCODE`: 3-bit operation selector.

The outputs are:
- `RESULT`: 4-bit ALU result.
- `ZERO`: Zero flag.
- `CARRY`: Carry flag.
- `OVERFLOW`: Overflow flag.

### 2. Reference Model

A reference model is implemented using an `always @(*)` block and a `case` statement.

It independently calculates the expected result and flags for each operation.

The reference model supports:
- Addition
- Subtraction
- Bitwise AND
- Bitwise OR
- Bitwise XOR
- Logical left shift
- Logical right shift
- Default operation

The expected outputs are stored separately and compared against the DUT outputs.

### 3. Exhaustive Verification

Nested `for` loops are used to generate every possible combination of the ALU inputs.

The number of test cases is:

\[
16 \times 16 \times 8 = 2048
\]

Where:
- A has 16 possible values.
- B has 16 possible values.
- OPCODE has 8 possible values.

For every combination, the testbench:
1. Applies the input values to the DUT.
2. Waits for the combinational logic to settle.
3. Calculates and retrieves the expected outputs.
4. Compares the actual and expected outputs.
5. Displays PASS or FAIL.
6. Updates the corresponding counter.

## Simulation Environment

- **HDL:** SystemVerilog
- **Simulator:** Icarus Verilog
- **Simulation Platform:** EDA Playground
- **Waveform Viewer:** EPWave

## Verification Results

<text_placeholder></text_placeholder>

| Parameter | Result |
|---|---:|
| Total test cases | 2,048 |
| Passed test cases | 2,048 |
| Failed test cases | 0 |
| Overall status | PASS |

The simulation successfully completed all 2,048 test cases without reporting any mismatches between the DUT and the reference model.

The testbench also generated a VCD waveform file for signal-level inspection.

## Files

- `design.sv` – RTL implementation of the 4-bit ALU.
- `testbench.sv` – Self-checking testbench containing the reference model and exhaustive test generation.
- `waveform1.png`, `waveform2.png`, `waveform3.png` – Simulation waveform evidences.
- `simulation_output.txt` – Console output showing the verification results.

## Key Learnings

Through this project, I learned how to:

- Develop a self-checking testbench for an RTL design.
- Build a reference model to verify hardware functionality.
- Use nested loops to automate exhaustive testing.
- Compare DUT outputs against expected values.
- Track verification results using PASS and FAIL counters.
- Interpret simulation output and inspect waveforms.

## Conclusion

The 4-bit ALU was verified using an exhaustive self-checking testbench covering all 2,048 possible input and opcode combinations.

The simulation completed successfully with 2,048 PASS cases and zero FAIL cases, demonstrating that the DUT outputs matched the reference model for every tested combination.
