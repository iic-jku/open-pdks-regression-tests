v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Schottky Diode schottky_nbl1} 1250 -1690 0 0 1 1 {hcenter=true}
N 1190 -960 1190 -940 {}
N 1190 -880 1190 -860 {}
N 1200 -900 1200 -870 {}
N 1200 -870 1310 -870 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {devices/iopin.sym} 1190 -960 3 0 {name=p1 lab=C}
C {devices/iopin.sym} 1190 -860 1 0 {name=p2 lab=A}
C {devices/iopin.sym} 1310 -870 0 0 {name=p4 lab=B}
C {sg13g2_pr/schottky_nbl1.sym} 1190 -910 0 0 {name=D1
model=schottky_nbl1
Nx=1
Ny=1
spiceprefix=X
}
