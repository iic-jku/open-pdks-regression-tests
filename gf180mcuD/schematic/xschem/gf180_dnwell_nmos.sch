v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {3.3 V NFET in a Deep N-Well} 1250 -1690 0 0 1 1 {hcenter=true}
T {VDD ties the deep N-well, VSS the substrate.
No device in this schematic connects to them.} 1050 -800 0 0 0.5 0.5 {}
N 1150 -990 1150 -970 {}
N 1150 -910 1150 -880 {}
N 1150 -880 1150 -860 {}
N 1150 -940 1290 -940 {}
N 1290 -940 1290 -880 {}
N 1150 -880 1290 -880 {}
N 1090 -940 1110 -940 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/nfet_03v3.sym} 1130 -940 0 0 {name=M1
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
C {devices/iopin.sym} 1150 -860 1 0 {name=p2 lab=S}
C {devices/iopin.sym} 1410 -860 0 0 {name=p5 lab=VSS}
C {devices/iopin.sym} 1150 -990 3 0 {name=p1 lab=D}
C {devices/iopin.sym} 1090 -940 2 0 {name=p3 lab=G}
C {devices/iopin.sym} 1410 -990 0 0 {name=p4 lab=VDD}
