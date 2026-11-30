v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {LV NMOS in an Isolated P-Well (isolbox)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1190 -1030 1190 -1010 {}
N 1190 -890 1190 -850 {}
N 1190 -1030 1270 -1030 {}
N 1270 -1030 1270 -870 {}
N 1070 -950 1190 -950 {}
N 1490 -990 1490 -950 {}
N 1490 -890 1490 -870 {}
N 1410 -920 1450 -920 {}
N 1490 -920 1500 -920 {}
N 1500 -920 1500 -870 {}
N 1490 -870 1500 -870 {}
N 1270 -870 1490 -870 {}
N 1490 -870 1490 -850 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sg13g2_pr/isolbox.sym} 1190 -950 0 0 {name=D1
model=isolbox
l=8.0u
w=8.0u
spiceprefix=X
}
C {iopin.sym} 1190 -850 1 0 {name=p2 lab=VSS}
C {iopin.sym} 1490 -850 1 0 {name=p1 lab=S}
C {iopin.sym} 1070 -950 2 0 {name=p3 lab=VDD}
C {sg13g2_pr/sg13_lv_nmos.sym} 1470 -920 0 0 {name=M2
l=0.13u
w=0.15u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {iopin.sym} 1410 -920 2 0 {name=p4 lab=G}
C {iopin.sym} 1490 -990 3 0 {name=p5 lab=D}
