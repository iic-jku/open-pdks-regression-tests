v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {1.8 V Inverter in a Deep N-Well} 1250 -1690 0 0 1 1 {hcenter=true}
N 1250 -940 1250 -900 {}
N 1250 -870 1290 -870 {}
N 1290 -870 1290 -830 {}
N 1250 -830 1290 -830 {}
N 1250 -840 1250 -830 {}
N 1250 -830 1250 -820 {}
N 1330 -770 1350 -770 {}
N 1250 -1020 1250 -1000 {}
N 1250 -970 1330 -970 {}
N 1170 -970 1210 -970 {}
N 1170 -870 1210 -870 {}
N 1170 -970 1170 -920 {}
N 1170 -920 1170 -870 {}
N 1150 -920 1170 -920 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_01v8.sym} 1230 -870 0 0 {name=M1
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
C {iopin.sym} 1250 -820 1 0 {name=p2 lab=S}
C {iopin.sym} 1350 -770 0 0 {name=p5 lab=VSS}
C {sky130_fd_pr/pfet_01v8.sym} 1230 -970 0 0 {name=M2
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
C {iopin.sym} 1250 -1020 3 0 {name=p1 lab=D}
C {iopin.sym} 1150 -920 2 0 {name=p3 lab=G}
C {iopin.sym} 1330 -970 0 0 {name=p4 lab=VDD}
