v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Diode pd2nw_05v5 (Broken on Purpose: n/psd.8)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -880 1260 -860 {}
N 1260 -960 1260 -940 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/diode.sym} 1260 -910 0 0 {name=D1
model=diode_pd2nw_05v5
area=2.025e+11
perim=1.8e+06
spiceprefix=X
}
C {devices/iopin.sym} 1260 -960 3 0 {name=p1 lab=C}
C {devices/iopin.sym} 1260 -860 1 0 {name=p2 lab=A}
