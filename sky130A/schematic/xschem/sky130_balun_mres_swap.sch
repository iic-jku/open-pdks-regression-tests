v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Metal Res. res_generic_m5 and res_generic_m4 on a Balun (Broken on Purpose: S1 and CT Swapped)} 1250 -1690 0 0 0.9 0.9 {hcenter=true}
N 1140 -880 1140 -840 {lab=P1}
N 1140 -780 1140 -740 {lab=P2}
N 1360 -1020 1360 -980 {lab=S1}
N 1360 -920 1360 -880 {lab=CT}
N 1360 -880 1420 -880 {lab=CT}
N 1360 -780 1360 -740 {lab=S2}
N 1360 -880 1360 -840 {lab=CT}
C {title-3.sym} 0 0 0 0 {name=l1 author="Simon Dorrer" rev=1.0 lock=true}
C {sky130_fd_pr/res_generic_m5.sym} 1140 -810 0 0 {name=R1
W=4
L=2
model=res_generic_m5
mult=1
}
C {sky130_fd_pr/res_generic_m4.sym} 1360 -950 0 0 {name=R2
W=4
L=2
model=res_generic_m4
mult=1
}
C {sky130_fd_pr/res_generic_m4.sym} 1360 -810 0 0 {name=R3
W=4
L=2
model=res_generic_m4
mult=1
}
C {devices/iopin.sym} 1140 -880 3 0 {name=p1 lab=P1}
C {devices/iopin.sym} 1140 -740 1 0 {name=p2 lab=P2}
C {devices/iopin.sym} 1360 -1020 3 0 {name=p3 lab=S1}
C {devices/iopin.sym} 1360 -740 1 0 {name=p4 lab=S2}
C {devices/iopin.sym} 1420 -880 0 0 {name=p5 lab=CT}
