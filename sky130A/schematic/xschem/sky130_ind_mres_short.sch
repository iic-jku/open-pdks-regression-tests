v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Metal Res. res_generic_m5 and res_generic_m4 on a Spiral Inductor (Broken on Purpose: No Res., LA Shorted to LB)} 1250 -1690 0 0 0.8 0.8 {hcenter=true}
N 1260 -1040 1260 -1000 {}
N 1260 -940 1260 -880 {}
N 1260 -820 1260 -780 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Simon Dorrer" rev=1.0 lock=true}
C {sky130_fd_pr/res_generic_m5.sym} 1260 -970 0 0 {name=R1
W=4
L=2
model=res_generic_m5
mult=1
}
C {sky130_fd_pr/res_generic_m4.sym} 1260 -850 0 0 {name=R2
W=4
L=2
model=res_generic_m4
mult=1
}
C {devices/iopin.sym} 1260 -1040 3 0 {name=p1 lab=LA}
C {devices/iopin.sym} 1260 -780 1 0 {name=p2 lab=LB}
