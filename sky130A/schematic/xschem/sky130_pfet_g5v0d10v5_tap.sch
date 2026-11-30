v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {5 V Gate, 10.5 V Drain PFET with Bulk Tie} 1250 -1690 0 0 1 1 {hcenter=true}
N 1250 -960 1250 -930 {}
N 1250 -980 1250 -960 {}
N 1250 -900 1370 -900 {}
N 1370 -960 1370 -900 {}
N 1250 -960 1370 -960 {}
N 1250 -870 1250 -850 {}
N 1190 -900 1210 -900 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1230 -900 0 0 {name=M1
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
C {devices/iopin.sym} 1250 -980 3 0 {name=p1 lab=S}
C {devices/iopin.sym} 1250 -850 1 0 {name=p2 lab=D}
C {devices/iopin.sym} 1190 -900 2 0 {name=p3 lab=G}
