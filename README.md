# Enhanced-8-bit-Arithmetic-Logic-Unit
Enhanced 8-bit ALU on Digilent Basys3 FPGA Board (Xilinx Artix-7 XC7A35T) using Verilog HDL &amp; Vivado 2023.1. Supports 13 operations — Arithmetic (ADD, SUB, MUL, DIV), Logic (AND, OR, XOR, NOR, NOT), Shift/Rotate (SHL, SHR, ROL, ROR). Features 8-register file, 5 status flags, Mini CPU mode, and real-time 7-segment decimal display.

# Enhanced 8-Bit Arithmetic Logic Unit

**Implementation on Digilent Basys3 FPGA Board · Xilinx Artix-7 · Verilog HDL**

Rajiv Gandhi Institute of Technology, Kottayam — B.Tech ECE | Logic Circuit Design Project | 2025–26

---

## Overview

A fully functional Enhanced 8-bit ALU implemented on the Digilent Basys3 FPGA (Xilinx Artix-7 XC7A35T), supporting **13 distinct operations** across three functional units — Arithmetic, Logic, and Shift/Rotate. Features a register file (R0–R7), five status flags, hardware button debouncing, division-by-zero protection, and a Mini CPU Mode demonstrating a complete Fetch-Decode-Execute instruction cycle. All 13 operations verified on live hardware with under 1% FPGA resource utilisation.

---

## Hardware & Tools

| Item | Details |
|------|---------|
| FPGA Board | Digilent Basys3 — Xilinx Artix-7 XC7A35T |
| HDL | Verilog (IEEE 1364-2005) |
| Tool | Xilinx Vivado 2023.1 (WebPACK) |
| Clock | 100 MHz |
| Input | 16 slide switches + 5 push buttons |
| Output | 16 LEDs + 4-digit 7-segment display |

---

## Operations

### Arithmetic Unit — Press ▲ UP
| op_sel | Operation | Expression | Notes |
|--------|-----------|------------|-------|
| 0 | ADD | A + B | Overflow flag if > 255 |
| 1 | SUB | A − B | Negative flag if A < B |
| 2 | MUL | A × B | 16-bit result |
| 3 | DIV | A ÷ B | Returns 0xFFFF if B = 0 |

### Logic Unit — Press ◄ LEFT
| op_sel | Operation | Expression |
|--------|-----------|------------|
| 0 | AND | A & B |
| 1 | OR | A \| B |
| 2 | XOR | A ⊕ B |
| 3 | NOR | ~(A \| B) |
| 4 | NOT | ~A |

### Shift/Rotate Unit — Press ► RIGHT
| op_sel | Operation | Expression |
|--------|-----------|------------|
| 0 | SHL | A << 1 |
| 1 | SHR | A >> 1 |
| 2 | ROL | {A[6:0], A[7]} |
| 3 | ROR | {A[0], A[7:1]} |

---

## How to Use

1. Set SW[15:8] = Operand A, SW[7:0] = Operand B
2. Press ▲ / ◄ / ► to select unit
3. Press ● CENTER to cycle operations
4. Read result — 7-segment (decimal), LEDs (binary)
5. Press ▼ DOWN to reset

---

## File Structure

```
├── alu_top.v              # Top-level controller + FSM
├── alu_core.v             # All 13 operations (combinational)
├── debounce_onepulse.v    # Button debouncer (10ms filter)
├── bin_to_bcd.v           # Double-Dabble BCD converter
├── sevenseg_display.v     # 4-digit display driver (762 Hz)
└── alu_top.xdc            # Basys3 pin constraints
```

---

## Resource Utilisation

| Resource | Used | Available | % |
|----------|------|-----------|---|
| LUTs | 85 | 20,800 | < 1% |
| Flip-Flops | 47 | 41,600 | < 1% |
| DSP Slices | 1 | 90 | 1.1% |
| Block RAM | 0 | 50 | 0% |

---

## Team

| Name | 
|------|
| Mahesh Manoj |
| Joel Thomas |
| Meeralakshmi Vinod |

Department of Electronics and Communication Engineering
Rajiv Gandhi Institute of Technology, Kottayam — 2024–2028
