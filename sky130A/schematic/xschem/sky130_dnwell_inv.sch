v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {1.8 V Inverter in a Deep N-Well} 1250 -1690 0 0 1 1 {hcenter=true}
T {VSS ties the substrate.
No device in this schematic connects to it.} 1080 -730 0 0 0.5 0.5 {}
N 1180 -980 1180 -900 {}
N 1120 -1010 1140 -1010 {}
N 1120 -1010 1120 -940 {}
N 1120 -940 1120 -870 {}
N 1120 -870 1140 -870 {}
N 1080 -940 1120 -940 {}
N 1180 -1060 1180 -1040 {}
N 1180 -1010 1280 -1010 {}
N 1180 -870 1300 -870 {}
N 1300 -870 1300 -810 {}
N 1180 -810 1300 -810 {}
N 1180 -840 1180 -810 {}
N 1180 -810 1180 -790 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_01v8.sym} 1160 -870 0 0 {name=M1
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
C {devices/iopin.sym} 1180 -790 1 0 {name=p2 lab=S}
C {devices/iopin.sym} 1420 -790 0 0 {name=p5 lab=VSS}
C {sky130_fd_pr/pfet_01v8.sym} 1160 -1010 0 0 {name=M2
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
C {devices/iopin.sym} 1180 -1060 3 0 {name=p1 lab=D}
C {devices/iopin.sym} 1080 -940 2 0 {name=p3 lab=G}
C {devices/iopin.sym} 1280 -1010 0 0 {name=p4 lab=VDD}
