v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {3.3 V Inverter in a Deep N-Well} 1250 -1690 0 0 1 1 {hcenter=true}
T {VSS ties the substrate.
No device in this schematic connects to it.} 1070 -730 0 0 0.5 0.5 {}
N 1170 -980 1170 -900 {}
N 1110 -1010 1130 -1010 {}
N 1110 -1010 1110 -940 {}
N 1110 -940 1110 -870 {}
N 1110 -870 1130 -870 {}
N 1070 -940 1110 -940 {}
N 1170 -1060 1170 -1040 {}
N 1170 -1010 1270 -1010 {}
N 1170 -870 1310 -870 {}
N 1310 -870 1310 -810 {}
N 1170 -810 1310 -810 {}
N 1170 -840 1170 -810 {}
N 1170 -810 1170 -790 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/nfet_03v3.sym} 1150 -870 0 0 {name=M1
L=0.70u
W=0.42u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {devices/iopin.sym} 1170 -790 1 0 {name=p2 lab=S}
C {devices/iopin.sym} 1430 -790 0 0 {name=p5 lab=VSS}
C {gf180mcu_fd_pr/pfet_03v3.sym} 1150 -1010 0 0 {name=M2
L=0.28u
W=0.42u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {devices/iopin.sym} 1170 -1060 3 0 {name=p1 lab=D}
C {devices/iopin.sym} 1070 -940 2 0 {name=p3 lab=G}
C {devices/iopin.sym} 1270 -1010 0 0 {name=p4 lab=VDD}
