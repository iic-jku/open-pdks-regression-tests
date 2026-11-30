v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {1.8 V and 5 V NFET and PFET with Shorted Terminals} 1250 -1690 0 0 1 1 {hcenter=true}
N 880 -980 880 -930 {}
N 880 -870 880 -820 {}
N 820 -900 840 -900 {}
N 820 -980 820 -900 {}
N 880 -900 1000 -900 {}
N 1000 -900 1000 -820 {}
N 1140 -980 1140 -930 {}
N 1140 -870 1140 -820 {}
N 1080 -900 1100 -900 {}
N 1080 -980 1080 -900 {}
N 1140 -900 1260 -900 {}
N 1260 -900 1260 -820 {}
N 1400 -980 1400 -930 {}
N 1400 -870 1400 -820 {}
N 1340 -900 1360 -900 {}
N 1340 -980 1340 -900 {}
N 1400 -900 1520 -900 {}
N 1520 -900 1520 -820 {}
N 1660 -980 1660 -930 {}
N 1660 -870 1660 -820 {}
N 1600 -900 1620 -900 {}
N 1600 -980 1600 -900 {}
N 1660 -900 1780 -900 {}
N 1780 -900 1780 -820 {}
N 760 -980 820 -980 {}
N 820 -980 880 -980 {}
N 880 -980 1080 -980 {}
N 1080 -980 1140 -980 {}
N 1140 -980 1340 -980 {}
N 1340 -980 1400 -980 {}
N 1400 -980 1600 -980 {}
N 1600 -980 1660 -980 {}
N 1660 -980 1820 -980 {}
N 760 -820 880 -820 {}
N 880 -820 1000 -820 {}
N 1000 -820 1140 -820 {}
N 1140 -820 1260 -820 {}
N 1260 -820 1400 -820 {}
N 1400 -820 1520 -820 {}
N 1520 -820 1660 -820 {}
N 1660 -820 1780 -820 {}
N 1780 -820 1820 -820 {}
N 760 -980 760 -820 {}
N 1820 -980 1820 -820 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_01v8.sym} 860 -900 0 0 {name=M1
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
C {sky130_fd_pr/pfet_01v8.sym} 1120 -900 0 0 {name=M2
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1380 -900 0 0 {name=M3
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1640 -900 0 0 {name=M4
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
C {devices/iopin.sym} 760 -980 2 0 {name=p1 lab=VDD}
