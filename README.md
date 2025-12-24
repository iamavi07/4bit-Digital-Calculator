# Digital Calculator using Verilog HDL (ModelSim)

## Overview
This project presents the design and simulation of a **4-bit digital calculator** implemented using **Verilog HDL**.  
The calculator supports basic arithmetic operations: addition, subtraction, multiplication, and division; and is verified through simulation using **ModelSim**.

The primary focus of this project is to understand how arithmetic operations are realized at the **digital logic and register-transfer level**, with emphasis on **structural and hierarchical design**, as commonly followed in **VLSI frontend development**.

---

## Project Objectives
- Design a functional 4-bit digital calculator using Verilog
- Implement arithmetic operations using fundamental digital logic principles
- Practice hierarchical and modular design methodology
- Gain hands-on experience with ModelSim simulation and waveform analysis
- Maintain a clean project structure suitable for academic submission and version control

---

## Supported Operations
The calculator operates on two 4-bit binary inputs and supports the following operations:

- **Addition (ADD)**  
- **Subtraction (SUB)**  
- **Multiplication (MUL)**  
- **Division (DIV)**  

An operation select signal is used to choose the required arithmetic function.

---

## Design Approach and Architecture

The calculator is implemented using a modular architecture, where each arithmetic function is designed as an independent module and integrated at the top level.

### Key Design Blocks

- **Adder**  
  A 4-bit ripple carry adder constructed using half adders and full adders. This block demonstrates structural modeling and carry propagation.

- **Subtractor**  
  Implemented using the **two’s complement method**, allowing subtraction to be performed using the same adder hardware.

- **Multiplier**  
  Designed using **partial product generation** and shift-add logic. For 4-bit operands, the multiplier produces an 8-bit output.

- **Divider**  
  Implemented behaviorally for simplicity. This approach is suitable for a Level-1 design and helps focus on overall system integration.

- **Output Selection Logic**  
  A multiplexer selects the appropriate output based on the control signal.

All arithmetic modules operate in parallel, and the final result is selected through control logic.

---
## Project Directory Overview

- **src/**  
  Contains all Verilog design modules, including the half adder, full adder, ripple carry adder, subtractor, multiplier, divider, and the top-level calculator module.

- **tb/**  
  Contains the Verilog testbench used to verify the functional correctness of the calculator.

- **simulation/**  
  Contains simulation artifacts such as the ModelSim waveform screenshot used for verification.
---

## Example Test Case

For input values:
- **A = 8**
- **B = 2**

The observed outputs are:

| Operation | Result |
|---------|--------|
| ADD | 10 |
| SUB | 6 |
| MUL | 16 |
| DIV | 4 |

---

## Tools and Technologies
- **Verilog HDL**
- **ModelSim (Intel / QuestaSim)**
- Digital Logic Design concepts

---

## Notes
- Structural modeling is emphasized for adders and subtractors to reflect hardware-level design.
- Division is implemented behaviorally to limit design complexity.
- The design can be extended to higher bit-widths with minimal modifications.

---

## Author
**Avinash Tanti**

