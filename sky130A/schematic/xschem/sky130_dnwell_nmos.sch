v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {1.8 V NFET in a Deep N-Well} 1250 -1690 0 0 1 1 {hcenter=true}
T {VDD ties the deep N-well, VSS the substrate.
No device in this schematic connects to them.} 1060 -800 0 0 0.5 0.5 {}
N 1160 -990 1160 -970 {}
N 1160 -910 1160 -880 {}
N 1160 -880 1160 -860 {}
N 1160 -940 1280 -940 {}
N 1280 -940 1280 -880 {}
N 1160 -880 1280 -880 {}
N 1100 -940 1120 -940 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_01v8.sym} 1140 -940 0 0 {name=M1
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
C {devices/iopin.sym} 1160 -860 1 0 {name=p2 lab=S}
C {devices/iopin.sym} 1400 -860 0 0 {name=p5 lab=VSS}
C {devices/iopin.sym} 1160 -990 3 0 {name=p1 lab=D}
C {devices/iopin.sym} 1100 -940 2 0 {name=p3 lab=G}
C {devices/iopin.sym} 1400 -990 0 0 {name=p4 lab=VDD}
