v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Two LV NMOS in Isolated P-Wells (isolbox) as Subcells} 1250 -1690 0 0 1 1 {hcenter=true}
N 1140 -920 1160 -920 {}
N 1140 -880 1160 -880 {}
N 1360 -920 1380 -920 {}
N 1360 -880 1380 -880 {}
N 1040 -1020 1040 -980 {}
N 1040 -1020 1260 -1020 {}
N 1260 -1020 1480 -1020 {}
N 1480 -1020 1480 -980 {}
N 1260 -1020 1260 -1000 {}
N 1040 -820 1040 -780 {}
N 1040 -780 1260 -780 {}
N 1260 -780 1480 -780 {}
N 1480 -820 1480 -780 {}
N 1260 -780 1260 -760 {}
N 920 -900 940 -900 {}
N 920 -1060 920 -900 {}
N 920 -1060 1260 -1060 {}
N 1260 -1060 1600 -1060 {}
N 1600 -1060 1600 -900 {}
N 1580 -900 1600 -900 {}
N 1260 -1080 1260 -1060 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Simon Dorrer" rev=1.0 lock=true}
C {devices/iopin.sym} 1160 -920 0 0 {name=p1 lab=D1}
C {devices/iopin.sym} 1360 -920 2 0 {name=p2 lab=D2}
C {devices/iopin.sym} 1260 -1080 3 0 {name=p3 lab=G}
C {devices/iopin.sym} 1160 -880 0 0 {name=p4 lab=S1}
C {devices/iopin.sym} 1360 -880 2 0 {name=p5 lab=S2}
C {devices/iopin.sym} 1260 -1000 1 0 {name=p6 lab=VDD}
C {devices/iopin.sym} 1260 -760 1 0 {name=p7 lab=VSS}
C {sg13_dnwell_nmos.sym} 960 -840 0 0 {name=x1}
C {sg13_dnwell_nmos.sym} 1560 -840 0 1 {name=x2}
