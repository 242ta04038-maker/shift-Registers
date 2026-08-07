# 4-bit Shift Register using Verilog

## Project Overview

A Shift Register is a sequential logic circuit used to store and transfer binary data. It consists of a series of flip-flops connected in sequence. On each clock pulse, the data shifts one position.

This project implements a **4-bit Serial-In Serial-Out (SISO) Shift Register** using Verilog HDL.

---

## Features

- 4-bit Shift Register
- Serial Data Input
- Serial Data Output
- Active-high synchronous reset
- Positive edge-triggered clock
- Easy to simulate using ModelSim, Vivado, Icarus Verilog, and EDA Playground

---

## Inputs and Outputs

| Signal | Width | Description |
|---------|-------|-------------|
| clk | 1 | Clock input |
| reset | 1 | Active-high reset |
| serial_in | 1 | Serial input data |
| q | 4 | Shift register contents |
| serial_out | 1 | Serial output data |

---

## Working Principle

- When reset is HIGH, all register bits become `0000`.
- On every rising edge of the clock:
  - The input bit enters the first flip-flop.
  - Existing bits shift one position to the right.
  - The last bit appears at the serial output.

Example:

Input Stream: **1 → 0 → 1 → 1**

Register Contents:

```
Clock 1 : 1000
Clock 2 : 0100
Clock 3 : 1010
Clock 4 : 1101
```

---

## Block Diagram

```
Serial In -->[DFF]-->[DFF]-->[DFF]-->[DFF]--> Serial Out
                 Q0      Q1      Q2      Q3
```

---

## Files

- shift_register.v
- shift_register_tb.v
- simulation_results.txt
- waveform.png

---

## Applications

- Serial Communication
- Data Storage
- Data Transfer
- Digital Signal Processing
- FPGA and Embedded Systems

---

## Software Required

- ModelSim
- Vivado
- Icarus Verilog
- EDA Playground

---

## Simulation Steps

1. Compile:
   - shift_register.v
   - shift_register_tb.v

2. Run:
```
run -all
```

3. Observe the waveform.

---

## Author

GitHub Project: 4-bit Shift Register using Verilog