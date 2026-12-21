# Week 2 – 4-bit Arithmetic Logic Unit (ALU)

## 1. Project Overview

This project implements a **4-bit Arithmetic Logic Unit (ALU)** using Verilog/SystemVerilog as part of the Altrion VLSI coursework.

The ALU performs seven operations across three functional units:

- Arithmetic operations: Addition and Subtraction.
- Logical operations: AND, OR and XOR.
- Shift operations: Logical Left Shift and Logical Right Shift.

A 3-bit opcode determines the operation to be performed. The design also generates three status flags: Zero, Carry and Overflow.

The design is implemented using modular RTL, with separate modules for arithmetic, logic and shift operations, integrated through a top-level ALU module.

## 2. Project Objectives

- Design a 4-bit ALU supporting seven operations.
- Implement addition and subtraction using a common arithmetic unit.
- Use two's complement arithmetic for subtraction.
- Implement logical operations using combinational logic.
- Implement logical left and right shifts.
- Use a 3-bit opcode to select the required operation.
- Generate Zero, Carry and Overflow flags.
- Verify the design using a self-checking testbench.
- Validate the functionality across all possible input and opcode combinations.

## 3. ALU Architecture

The design consists of the following functional blocks:

### 3.1 Arithmetic Unit

The arithmetic unit performs both addition and subtraction using a common 4-bit ripple-carry adder structure.

Subtraction is implemented using two's complement arithmetic:

\[
A-B=A+\overline{B}+1
\]

The `SUB` control signal determines the operation:

- `SUB = 0`: Addition.
- `SUB = 1`: Subtraction.

The operand B is XORed with the SUB signal, and the initial carry-in is also set to SUB.

### 3.2 Logic Unit

The logic unit performs three bitwise operations:

- AND
- OR
- XOR

A 2-bit `L_SEL` signal selects the required operation.

### 3.3 Shift Unit

The shift unit supports:

- Logical Left Shift.
- Logical Right Shift.

The shift amount is obtained from the two least significant bits of operand B (`B[1:0]`).

The `SH_SEL` control signal determines the direction:

- `SH_SEL = 0`: Left Shift.
- `SH_SEL = 1`: Right Shift.

The shift unit also generates a carry output representing the last bit shifted out. A shift amount of zero produces a carry of zero.

### 3.4 Opcode Decoder and Result Selection

The top-level ALU decodes the 3-bit opcode and generates the required control signals.

All three functional units operate in parallel. The opcode-controlled selection logic determines which functional-unit result becomes the final ALU output.

## 4. Opcode Mapping

The following opcode mapping is used in this implementation.

| Opcode | Operation | Functional Unit |
|:---:|---|---|
| `000` | Addition | Arithmetic |
| `001` | Subtraction | Arithmetic |
| `010` | Bitwise AND | Logic |
| `011` | Bitwise OR | Logic |
| `100` | Bitwise XOR | Logic |
| `101` | Logical Left Shift | Shift |
| `110` | Logical Right Shift | Shift |
| `111` | Default operation | None |

The `111` opcode produces a zero result with the Zero flag asserted.

## 5. Status Flags

The ALU generates three status flags based on the selected operation.

### 5.1 Zero Flag

The Zero flag indicates whether the final ALU result is zero.

- `ZERO = 1`: Result is `0000`.
- `ZERO = 0`: Result is non-zero.

The Zero flag is calculated from the final selected result, rather than from an individual functional unit.

### 5.2 Carry Flag

The Carry flag is selected according to the operation.

- Addition: Carry-out from the arithmetic unit.
- Subtraction: Carry-out from the two's complement subtraction.
- Logical operations: Zero.
- Shift operations: Last bit shifted out.
- Default operation: Zero.

For subtraction, a carry-out of 1 indicates that no borrow occurred, while a carry-out of 0 indicates a borrow.

### 5.3 Overflow Flag

The Overflow flag indicates signed arithmetic overflow in 4-bit two's complement operations.

The representable signed range is:

\[
-8 \leq A,B \leq 7
\]

Overflow is generated only for addition and subtraction.

For addition:

\[
V_{ADD}=\overline{(A_3\oplus B_3)}\cdot(A_3\oplus R_3)
\]

For subtraction:

\[
V_{SUB}=(A_3\oplus B_3)\cdot(A_3\oplus R_3)
\]

Here, \(R\) represents the 4-bit arithmetic result.

For logical operations, shift operations and the default opcode, the Overflow flag is zero.

## 6. Module Description

The RTL design is organized into the following modules:

| Module | Description |
|---|---|
| `parallel_AS` | One-bit arithmetic stage supporting addition and subtraction |
| `arithmetic_unit` | Four-bit ripple-carry arithmetic unit |
| `logic_unit` | Performs AND, OR and XOR operations |
| `shift_unit` | Performs logical left and right shifts |
| `alu` | Top-level module integrating the functional units, opcode selection and flag generation |

The modular architecture improves readability, reusability and verification.

## 7. Verification and Testing

A self-checking testbench was developed to verify the ALU against an independently calculated reference model.

### 7.1 Exhaustive Testing

Both operands are 4-bit values, giving 16 possible values each.

The opcode is 3 bits, giving 8 possible operation codes.

Therefore, the total number of test combinations is:

\[
16\times16\times8=\boxed{2048}
\]

The testbench systematically evaluates every combination of:

- Operand A: `0000` to `1111`.
- Operand B: `0000` to `1111`.
- Opcode: `000` to `111`.

### 7.2 Reference Model

The expected outputs are calculated independently in the testbench using behavioural operations and arithmetic checks.

The testbench compares the DUT outputs against the expected values for:

- `RESULT`
- `ZERO`
- `CARRY`
- `OVERFLOW`

Each test case is classified as PASS or FAIL.

### 7.3 Simulation Results

| Verification Metric | Result |
|---|---:|
| Total test combinations | 2,048 |
| Passed test cases | 2,048 |
| Failed test cases | 
