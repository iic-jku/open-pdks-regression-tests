v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Cap. Varactor cap_var_hvt (Broken on Purpose: varac.5)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1300 -960 1300 -940 {}
N 1300 -880 1300 -860 {}
N 1240 -890 1260 -890 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/cap_var_hvt.sym} 1300 -910 0 0 {name=C1
model=cap_var_hvt
W=1
L=0.18
VM=1
spiceprefix=X
}
C {devices/iopin.sym} 1300 -960 3 0 {name=p1 lab=C0}
C {devices/iopin.sym} 1300 -860 1 0 {name=p2 lab=C1}
C {devices/iopin.sym} 1240 -890 2 0 {name=p3 lab=B}
