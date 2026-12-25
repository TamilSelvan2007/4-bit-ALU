# Week 4 – ALU Synthesis and Schematic Generation

## 1. Project Overview

This project implements a 4-bit Arithmetic Logic Unit (ALU) using SystemVerilog and performs functional verification and logic synthesis using open-source EDA tools.

The ALU supports arithmetic, logical and shift operations selected through a 3-bit opcode.

## 2. ALU Architecture

The design consists of the following modules:

- **Arithmetic Unit (AU):** Performs addition and subtraction using a 4-bit ripple-connected arithmetic structure.
- **Logic Unit (LU):** Performs AND, OR and XOR operations.
- **Shift Unit (SU):** Performs left and right shift operations.
- **ALU Top Module:** Decodes the opcode, selects the operation and generates the output flags.

### Opcode Mapping

| Opcode | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | Shift Left |
| 110 | Shift Right |
| 111 | Default |

The ALU provides RESULT, ZERO, CARRY and OVERFLOW outputs.

## 3. Functional Verification

The design was simulated using Icarus Verilog with a self-checking testbench.

The testbench exhaustively evaluates all input combinations:

- A: 16 possible values
- B: 16 possible values
- Opcode: 8 possible values
- Total: 16 × 16 × 8 = **2,048 test cases**

### Simulation Result

- Passed test cases: 2,048
- Simulation completed normally.
- No failed test cases were reported in the simulation summary.

The simulation output is saved in `simulation_output.txt`, and the waveform is available as `filename.vcd`.

## 4. Logic Synthesis

Synthesis was performed using Yosys 0.72+113 from OSS CAD Suite.

### Synthesis Command

```bash
yosys -p "read_verilog -sv design.sv; hierarchy -check -top alu; synth -top alu; stat"
```

### Synthesis Observations

- SystemVerilog parsing completed successfully.
- Hierarchy check completed successfully.
- Synthesis and ABC logic mapping completed successfully.
- No latches were inferred in the combinational outputs.
- Generic synthesized design hierarchy: 121 logic cells.

**Note:** The reported cell count represents generic Yosys/ABC logic cells. It is not a technology-specific ASIC standard-cell count or physical implementation result.

The complete synthesis log is available in `synthesis_report.txt`.

## 5. Schematic Generation

An RTL-level schematic was generated using Yosys and Graphviz.

### Yosys Command

```bash
yosys -p "read_verilog -sv design.sv; hierarchy -check -top alu; proc; opt; show -format dot -prefix alu_rtl -viewer none alu"
```

### Graphviz Export Commands

```bash
dot -Tpng alu_rtl.dot -o alu_rtl.png
dot -Tsvg alu_rtl.dot -o alu_rtl.svg
```

The repository includes:
- `alu_rtl.png` – PNG schematic preview.
- `alu_rtl.svg` – Scalable vector schematic.
- `alu_rtl.dot` – Graphviz source file.

The schematic represents the processed RTL design and is distinct from the fully synthesized gate-level netlist.

## 6. Project Files

| File | Description |
|---|---|
| `design.sv` | ALU SystemVerilog source |
| `testbench.sv` | Self-checking testbench |
| `simulation_output.txt` | Simulation results |
| `filename.vcd` | Simulation waveform |
| `synthesis_report.txt` | Yosys synthesis report |
| `alu_rtl.png` | RTL schematic preview |
| `alu_rtl.svg` | Scalable RTL schematic |
| `alu_rtl.dot` | Graphviz source |

## 7. Tools Used

- SystemVerilog
- Icarus Verilog
- Yosys 0.72+113
- OSS CAD Suite
- Graphviz 16.1.3
- EPWave / VCD waveform viewing

## 8. Reproducing the Results

### Simulation

```bash
iverilog -Wall -g2012 -o alu_sim design.sv testbench.sv
vvp alu_sim
```

### Synthesis

```bash
yosys -p "read_verilog -sv design.sv; hierarchy -check -top alu; synth -top alu; stat"
```

### RTL Schematic

```bash
yosys -p "read_verilog -sv design.sv; hierarchy -check -top alu; proc; opt; show -format dot -prefix alu_rtl -viewer none alu"
dot -Tpng alu_rtl.dot -o alu_rtl.png
dot -Tsvg alu_rtl.dot -o alu_rtl.svg
```

---

**Project Status:** Functional verification and generic logic synthesis completed.
