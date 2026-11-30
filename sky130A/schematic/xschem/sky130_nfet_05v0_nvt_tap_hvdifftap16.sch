v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {5 V Native NFET with Bulk Tie (Broken on Purpose: hvdifftap.16)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1290 -910 1330 -910 {}
N 1330 -910 1330 -870 {}
N 1290 -870 1330 -870 {}
N 1290 -880 1290 -870 {}
N 1290 -870 1290 -860 {}
N 1230 -910 1250 -910 {}
N 1290 -960 1290 -940 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_05v0_nvt.sym} 1270 -910 0 0 {name=M1
W=0.42
L=0.9
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_05v0_nvt
spiceprefix=X
}
C {iopin.sym} 1290 -960 3 0 {name=p1 lab=D}
C {iopin.sym} 1290 -860 1 0 {name=p2 lab=S}
C {iopin.sym} 1230 -910 2 0 {name=p3 lab=G}
