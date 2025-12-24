# 🧮 Digital Calculator using Verilog (ModelSim)

## 📌 Overview
This project implements a **4-bit Digital Calculator** using **Verilog HDL**, designed with a **structural (gate-level dominant) approach**.  
The calculator performs basic arithmetic operations and is simulated and verified using **ModelSim**.

The objective of this project is to understand **digital arithmetic circuits**, **hierarchical design**, and **VLSI frontend modeling concepts** by building the system from basic logic blocks.

---

## 🎯 Objectives
- Design a 4-bit calculator using Verilog HDL
- Implement arithmetic operations using digital logic concepts
- Emphasize **structural modeling** over behavioral shortcuts
- Verify correctness using ModelSim waveform simulation
- Follow proper project organization suitable for GitHub and academic submission

---

## 🔧 Features
- 4-bit binary input operands
- Supported operations:
  - Addition (ADD)
  - Subtraction (SUB)
  - Multiplication (MUL)
  - Division (DIV)
- Modular and hierarchical design
- Structural implementation of:
  - Half Adder
  - Full Adder
  - Ripple Carry Adder
- Simulation-based verification using ModelSim

---

## 🏗️ Architecture Description

The calculator is designed using multiple interconnected modules:

- **Adder**  
  Implemented using a 4-bit ripple carry adder built from half adders and full adders.

- **Subtractor**  
  Implemented using the **two’s complement method**, reusing the adder hardware.

- **Multiplier**  
  Implemented using **partial product generation** and shift-add logic.  
  Produces an 8-bit result for 4-bit inputs.

- **Divider**  
  Implemented behaviorally for simplicity (suitable for Level-1 design).

- **Output Selector (MUX)**  
  A control signal selects the required operation output.

All modules operate in parallel, and the final output is selected using multiplexer logic.

---

## 📂 Project Structure

Digital-Calculator-Verilog/
├── src/                # Verilog design modules
│   ├── half_adder.v        # Basic half adder
│   ├── full_adder.v        # Full adder using half adders
│   ├── ripple_adder_4bit.v # 4-bit ripple carry adder
│   ├── subtractor_4bit.v   # 4-bit subtractor (2’s complement)
│   ├── multiplier_4bit.v   # 4-bit multiplier
│   ├── divider_4bit.v      # 4-bit divider
│   └── calculator_top.v    # Top-level calculator module
│
├── tb/
│   └── calculator_tb.v     # Testbench
│
├── simulation/
│   └── waveform.png        # Simulation waveform

## Sample Output

For inputs A = 8 and B = 2:

- ADD → 10
- SUB → 6
- MUL → 16
- DIV → 4


## Tools Used
- Verilog HDL
- ModelSim

## Author
Avinash Tanti

