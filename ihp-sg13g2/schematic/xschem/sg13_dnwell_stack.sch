v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Isolated LV NMOS (isolbox) on the Drain of an LV NMOS} 1250 -1690 0 0 1 1 {hcenter=true}
N 1210 -980 1230 -980 {}
N 1330 -1060 1330 -1040 {}
N 1190 -940 1230 -940 {}
N 1190 -940 1190 -870 {}
N 1190 -840 1330 -840 {}
N 1330 -880 1330 -840 {}
N 1330 -840 1330 -820 {}
N 1190 -810 1190 -790 {}
N 1090 -840 1110 -840 {}
N 1110 -840 1150 -840 {}
N 1110 -840 1110 -700 {}
N 1110 -700 1470 -700 {}
N 1470 -960 1470 -700 {}
N 1430 -960 1470 -960 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Simon Dorrer" rev=1.0 lock=true}
C {devices/iopin.sym} 1210 -980 2 0 {name=p1 lab=OUT}
C {devices/iopin.sym} 1090 -840 2 0 {name=p2 lab=G}
C {devices/iopin.sym} 1190 -790 1 0 {name=p3 lab=IN}
C {devices/iopin.sym} 1330 -1060 3 0 {name=p4 lab=VDD}
C {devices/iopin.sym} 1330 -820 1 0 {name=p5 lab=VSS}
C {sg13_dnwell_nmos.sym} 1410 -900 0 1 {name=x1}
C {sg13g2_pr/sg13_lv_nmos.sym} 1170 -840 0 0 {name=M1
l=0.13u
w=0.15u
ng=1
m=1
model=sg13_lv_nmos
spiceprefix=X
}
