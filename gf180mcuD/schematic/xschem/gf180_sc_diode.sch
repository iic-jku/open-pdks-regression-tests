v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Schottky Diode sc_diode} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -960 1260 -940 {}
N 1260 -880 1260 -860 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/sc_diode.sym} 1260 -910 0 0 {name=D1
model=sc_diode
r_w=0.62u
r_l=1u
m=1
}
C {devices/iopin.sym} 1260 -960 3 0 {name=p1 lab=A}
C {devices/iopin.sym} 1260 -860 1 0 {name=p2 lab=C}
