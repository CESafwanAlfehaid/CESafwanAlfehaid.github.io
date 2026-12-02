# 3-bit Magnitude Comparator

COE 415 (VLSI) team project, Qassim University, May 2026. Team of three students.

> **Known issue, under review: a logic check of the published netlist suggests some input pairs may give incorrect outputs.**

## Overview
A combinational CMOS circuit that compares two 3-bit numbers, A (A2 A1 A0) and B (B2 B1 B0), with three outputs: A>B, A=B and A<B.

![Block diagram](images/block-diagram.png)

## Design
Built in S-Edit from transistor-level gates, then combined into the comparator.

![Comparator schematic](images/schematic-comparator.png)

## Simulation
SPICE transient and DC analyses. Netlists are in `netlists/`.

![Transient simulation](images/sim-transient-comparator.png)
![DC simulation](images/sim-dc-comparator.png)

## Files
- `images/`: block diagram, schematics, symbol and waveforms
- `netlists/`: comparator, AND and XNOR netlists
