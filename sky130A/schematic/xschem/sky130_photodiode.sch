v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Photodiode} 1250 -1690 0 0 1 1 {hcenter=true}
N 1270 -880 1270 -860 {}
N 1270 -960 1270 -940 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/photodiode.sym} 1270 -910 0 0 {name=D1
model=photodiode
area=1.681e+11
perim=1.64e+06
spiceprefix=X
}
C {devices/iopin.sym} 1270 -960 3 0 {name=p1 lab=C}
C {devices/iopin.sym} 1270 -860 1 0 {name=p2 lab=A}
