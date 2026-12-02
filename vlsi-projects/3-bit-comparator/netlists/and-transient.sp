.probe
.options probefilename="sedit.dat"
+ probesdbfile="3-bit comparator.sdb"
+ probetopmodule="And"
+ abstol=1e-6
+ reltol=0.01
+ vntol=1e-4
+ itl1=500
+ itl2=500
+ itl4=100
.SUBCKT Inv A Y Gnd Vdd
M1 Y A Gnd Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M2 Y A Vdd Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
.ENDS

.SUBCKT nand2 A B Y Gnd Vdd
M1 Y A N2 Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M2 N2 B Gnd Gnd NMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M3 Y A Vdd Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
M4 Y B Vdd Vdd PMOS L=2u W=22u AD=66p PD=24u AS=66p PS=24u
.ENDS
XInv_1 N1 Y Gnd Vdd Inv
Xnand2_1 A B N1 Gnd Vdd nand2
Vdd Vdd Gnd DC 5
VA A Gnd PULSE(0 5 0 10n 10n 200n 400n)
VB B Gnd PULSE(0 5 0 10n 10n 100n 200n)
.TRAN 2n 800n
.PRINT TRAN V(A) V(B) V(Y)
.MODEL NMOS NMOS LEVEL=1 VTO=0.7 KP=110u GAMMA=0.4 PHI=0.7 LAMBDA=0.04
.MODEL PMOS PMOS LEVEL=1 VTO=-0.7 KP=50u GAMMA=0.57 PHI=0.8 LAMBDA=0.05
.end
