v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {1.8 V and 5 V NFET and PFET with Shorted Terminals} 1250 -1690 0 0 1 1 {hcenter=true}
N 1050 -940 1070 -940 {}
N 990 -910 1010 -910 {}
N 1050 -880 1070 -880 {}
N 1050 -910 1070 -910 {}
N 1290 -880 1310 -880 {}
N 1230 -910 1250 -910 {}
N 1290 -940 1310 -940 {}
N 1290 -910 1310 -910 {}
N 1530 -940 1550 -940 {}
N 1470 -910 1490 -910 {}
N 1530 -880 1550 -880 {}
N 1530 -910 1550 -910 {}
N 1770 -880 1790 -880 {}
N 1710 -910 1730 -910 {}
N 1770 -940 1790 -940 {}
N 1770 -910 1790 -910 {}
N 790 -910 830 -910 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_01v8.sym} 1030 -910 0 0 {name=M1
W=0.42
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 1070 -940 0 0 {name=l0_D sig_type=std_logic lab=VDD}
C {lab_pin.sym} 990 -910 2 0 {name=l0_G sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1070 -880 0 0 {name=l0_S sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1070 -910 0 0 {name=l0_B sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_01v8.sym} 1270 -910 0 0 {name=M2
W=0.42
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 1310 -880 0 0 {name=l1_D sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1230 -910 2 0 {name=l1_G sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1310 -940 0 0 {name=l1_S sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1310 -910 0 0 {name=l1_B sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1510 -910 0 0 {name=M3
W=0.42
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 1550 -940 0 0 {name=l2_D sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1470 -910 2 0 {name=l2_G sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1550 -880 0 0 {name=l2_S sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1550 -910 0 0 {name=l2_B sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1750 -910 0 0 {name=M4
W=0.42
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 1790 -880 0 0 {name=l3_D sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1710 -910 2 0 {name=l3_G sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1790 -940 0 0 {name=l3_S sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1790 -910 0 0 {name=l3_B sig_type=std_logic lab=VDD}
C {iopin.sym} 790 -910 2 0 {name=p1 lab=VDD}
