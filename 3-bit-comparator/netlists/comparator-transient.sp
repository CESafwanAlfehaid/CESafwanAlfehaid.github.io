* SPICE netlist written by S-Edit Win32 7.03
* Written on May 16, 2026 at 18:02:06
* Waveform probing commands
.probe
.options probefilename="sedit.dat"
+ probesdbfile="3-bit comparator.sdb"
+ probetopmodule="3-bit comp"
+ abstol=1e-6
+ reltol=0.01
+ vntol=1e-4
+ numnt=50
+ itl1=500
+ itl2=500
+ itl4=100
* Subcircuit: Inverter
.SUBCKT Inv A Y Gnd Vdd
M1 Y A Gnd Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M2 Y A Vdd Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
.ENDS
* Subcircuit: 2-input NAND
.SUBCKT nand2 A B Y Gnd Vdd
M1 Y A N2 Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M2 N2 B Gnd Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M3 Y A Vdd Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M4 Y B Vdd Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
.ENDS
* Subcircuit: AND gate
.SUBCKT And A B Y Gnd Vdd
XInv_1 N1 Y Gnd Vdd Inv
Xnand2_1 A B N1 Gnd Vdd nand2
.ENDS
* Subcircuit: OR gate
.SUBCKT Or A B Y Gnd Vdd
M1 N1 A Gnd Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M2 N1 B Gnd Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M3 N1 A N2 Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M4 N2 B Vdd Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
XInv_1 N1 Y Gnd Vdd Inv
.ENDS
* Subcircuit: XOR gate
.SUBCKT Xor A B Y Gnd Vdd
XInv_1 A AN Gnd Vdd Inv
XInv_2 B BN Gnd Vdd Inv
M1 Y A N1 Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u

M2 N1 B Gnd Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M3 Y AN N2 Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M4 N2 BN Gnd Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M5 Y A N3 Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M6 N3 AN Vdd Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M7 Y B N4 Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M8 N4 BN Vdd Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
.ENDS
* Main circuit: 3-bit comparator
XAnd_1 B2 N6 N8 Gnd Vdd And
XAnd_2 B0 N5 N9 Gnd Vdd And
XAnd_3 A0 N11 N21 Gnd Vdd And
XAnd_4 B1 N12 N18 Gnd Vdd And
XAnd_5 N19 N10 N20 Gnd Vdd And
XAnd_6 N10 N18 N7 Gnd Vdd And
XAnd_7 N20 N9 N2 Gnd Vdd And
XAnd_8 N20 N4 AeqB Gnd Vdd And
XAnd_9 N20 N13 N22 Gnd Vdd And
XInv_1 A0 N5 Gnd Vdd Inv
XInv_2 A2 N6 Gnd Vdd Inv
XInv_3 A1 N12 Gnd Vdd Inv
XInv_4 B0 N11 Gnd Vdd Inv
XInv_5 N21 N13 Gnd Vdd Inv
XOr_1 N3 N8 N23 Gnd Vdd Or
XXor_1 B0 A0 N4 Gnd Vdd Xor
XXor_2 B1 A1 N19 Gnd Vdd Xor
XXor_3 B2 A2 N10 Gnd Vdd Xor
XXor_4 N8 N7 N1 Gnd Vdd Xor
XXor_5 N2 N1 AltB Gnd Vdd Xor
XXor_6 N22 N23 AgtB Gnd Vdd Xor
Vdd Vdd Gnd DC 5
VA0 A0 Gnd PULSE(0 5 0 10n 10n 200n 400n)
VA1 A1 Gnd PULSE(0 5 0 10n 10n 400n 800n)
VA2 A2 Gnd PULSE(0 5 0 10n 10n 800n 1600n)
VB0 B0 Gnd PULSE(0 5 0 10n 10n 25n 50n)
VB1 B1 Gnd PULSE(0 5 0 10n 10n 50n 100n)
VB2 B2 Gnd PULSE(0 5 0 10n 10n 100n 200n)
* Transient Analysis
.TRAN 2n 3200n
.PRINT TRAN V(AgtB) V(AltB) V(AeqB)
.PRINT TRAN V(A0) V(A1) V(A2) V(B0) V(B1) V(B2)
.MODEL NMOS NMOS LEVEL=1 VTO=0.7 KP=110u GAMMA=0.4 PHI=0.7 LAMBDA=0.04
.MODEL PMOS PMOS LEVEL=1 VTO=-0.7 KP=50u GAMMA=0.57 PHI=0.8 LAMBDA=0.05
.end
