v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {1.8 V and 5 V NFET and PFET with Shorted Terminals} 1250 -1690 0 0 1 1 {hcenter=true}
N 900 -980 900 -930 {}
N 900 -870 900 -820 {}
N 840 -900 860 -900 {}
N 840 -980 840 -900 {}
N 900 -900 1020 -900 {}
N 1020 -900 1020 -820 {}
N 1160 -980 1160 -930 {}
N 1160 -870 1160 -820 {}
N 1100 -900 1120 -900 {}
N 1100 -980 1100 -900 {}
N 1160 -900 1280 -900 {}
N 1280 -900 1280 -820 {}
N 1420 -980 1420 -930 {}
N 1420 -870 1420 -820 {}
N 1360 -900 1380 -900 {}
N 1360 -980 1360 -900 {}
N 1420 -900 1540 -900 {}
N 1540 -900 1540 -820 {}
N 1680 -980 1680 -930 {}
N 1680 -870 1680 -820 {}
N 1620 -900 1640 -900 {}
N 1620 -980 1620 -900 {}
N 1680 -900 1800 -900 {}
N 1800 -900 1800 -820 {}
N 780 -980 840 -980 {}
N 840 -980 900 -980 {}
N 900 -980 1100 -980 {}
N 1100 -980 1160 -980 {}
N 1160 -980 1360 -980 {}
N 1360 -980 1420 -980 {}
N 1420 -980 1620 -980 {}
N 1620 -980 1680 -980 {}
N 780 -820 900 -820 {}
N 900 -820 1020 -820 {}
N 1020 -820 1160 -820 {}
N 1160 -820 1280 -820 {}
N 1280 -820 1420 -820 {}
N 1420 -820 1540 -820 {}
N 1540 -820 1680 -820 {}
N 1680 -820 1800 -820 {}
N 780 -980 780 -820 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_01v8.sym} 880 -900 0 0 {name=M1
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
C {sky130_fd_pr/pfet_01v8.sym} 1140 -900 0 0 {name=M2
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1400 -900 0 0 {name=M3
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1660 -900 0 0 {name=M4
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
C {iopin.sym} 780 -980 2 0 {name=p1 lab=VDD}
