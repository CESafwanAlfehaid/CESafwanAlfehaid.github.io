# Verilog Projects

COE 434 (Embedded Systems), Qassim University.

## 7-Segment Display on FPGA
A Verilog decoder that reads four slide switches and shows the digits 0 to 9 on a 7-segment display connected to an FPGA board through the Pmod header.

- [Report](7-segment-display/7-segment-display-fpga.pdf)
- [Verilog source](7-segment-display/segment72.v)
- [Pin constraints](7-segment-display/segment72.ucf)

## DC Motor PWM Control
Team lab project. A PWM module that drives a DC motor from a Digilent Atlys board, with a reset switch.

- [Report](dc-motor-pwm/dc-motor-pwm-report.pdf)
- [Verilog source](dc-motor-pwm/motor1.v)
- [Pin constraints](dc-motor-pwm/motor1.ucf)

## RAM Memory
Team lab project. A small memory holding four 2-bit values, written and read using switches, with the output shown on LEDs.

- [Report](ram-memory/ram-memory-report.pdf)
- [Verilog source](ram-memory/memory.v)
- [Pin constraints](ram-memory/memory.ucf)

## Stepper Motor Control
Team lab project. A state machine that drives a stepper motor through its four-phase sequence to a step count chosen with switches.

- [Report](stepper-motor/stepper-motor-report.pdf)
- [Verilog source](stepper-motor/motorstep.v)
- [Pin constraints](stepper-motor/motorstep.ucf)
