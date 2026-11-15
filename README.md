# 8-bit ALU in Verilog

A combinational 8-bit Arithmetic Logic Unit with 16 operations and a self-checking, exhaustive testbench.

## Files

| File | Description |
|---|---|
| `design.sv` | ALU module (`alu8`) |
| `testbench.sv` | Self-checking testbench (`tb_alu8`) |

## Interface

| Port | Dir | Width | Description |
|---|---|---|---|
| `a` | in | 8 | Operand A |
| `b` | in | 8 | Operand B |
| `op` | in | 4 | Operation select |
| `y` | out | 8 | Result |
| `carry` | out | 1 | Carry-out / borrow / shifted-out bit |
| `overflow` | out | 1 | Signed overflow (ADD, SUB, INC, DEC) |
| `zero` | out | 1 | High when `y == 0` |
| `negative` | out | 1 | Copy of `y[7]` |

## Operations

| op | Name | Result |
|---|---|---|
| 0000 | ADD | a + b |
| 0001 | SUB | a - b |
| 0010 | AND | a & b |
| 0011 | OR | a \| b |
| 0100 | XOR | a ^ b |
| 0101 | NOT | ~a |
| 0110 | SHL | a << 1 |
| 0111 | SHR | a >> 
