v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Schottky Diode schottky_nbl1} 1250 -1690 0 0 1 1 {hcenter=true}
N 1220 -880 1220 -860 {}
N 1220 -960 1220 -940 {}
N 1230 -900 1280 -900 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {iopin.sym} 1220 -960 3 0 {name=p1 lab=C}
C {iopin.sym} 1220 -860 1 0 {name=p2 lab=A}
C {iopin.sym} 1280 -900 0 0 {name=p4 lab=B}
C {sg13g2_pr/schottky_nbl1.sym} 1220 -910 0 0 {name=D1
model=schottky_nbl1
Nx=1
Ny=1
spiceprefix=X
}
