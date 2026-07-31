# 2-to-4 Decoder using Verilog

A **2-to-4 Decoder** is a combinational logic circuit that converts a 2-bit binary input into one of four active outputs. An enable (`EN`) input controls whether the decoder is active.

## Features

- Verilog HDL implementation
- Enable (`EN`) input
- Complete testbench
- Beginner-friendly project
- Compatible with Icarus Verilog and ModelSim

## Truth Table

| EN | A | B | Y0 | Y1 | Y2 | Y3 |
|----|---|---|----|----|----|----|
|0|X|X|0|0|0|0|
|1|0|0|1|0|0|0|
|1|0|1|0|1|0|0|
|1|1|0|0|0|1|0|
|1|1|1|0|0|0|1|

## Project Files

- `decoder_2x4.v` – Decoder design
- `decoder_2x4_tb.v` – Testbench
- `README.md` – Documentation

## Simulation

Compile:

```bash
iverilog -o decoder decoder_2x4.v decoder_2x4_tb.v
```

Run:

```bash
vvp decoder
```

## Expected Output

```
EN A B | Y0 Y1 Y2 Y3
---------------------
0  0 0 | 0 0 0 0
1  0 0 | 1 0 0 0
1  0 1 | 0 1 0 0
1  1 0 | 0 0 1 0
1  1 1 | 0 0 0 1
```

## Applications

- Memory address decoding
- Instruction decoding in processors
- Chip select circuits
- Digital communication systems

