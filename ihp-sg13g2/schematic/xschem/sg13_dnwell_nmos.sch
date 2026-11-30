v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {LV NMOS in an Isolated P-Well (isolbox)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1360 -1060 1360 -1040 {}
N 1300 -1010 1320 -1010 {}
N 1360 -1010 1480 -1010 {}
N 1480 -1010 1480 -950 {}
N 1360 -950 1480 -950 {}
N 1360 -980 1360 -950 {}
N 1360 -950 1360 -930 {}
N 1360 -930 1360 -910 {}
N 1180 -930 1360 -930 {}
N 1100 -870 1180 -870 {}
N 1180 -810 1180 -790 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sg13g2_pr/isolbox.sym} 1180 -870 0 0 {name=D1
model=isolbox
l=8.0u
w=8.0u
spiceprefix=X
}
C {devices/iopin.sym} 1180 -790 1 0 {name=p2 lab=VSS}
C {devices/iopin.sym} 1360 -910 1 0 {name=p1 lab=S}
C {devices/iopin.sym} 1100 -870 2 0 {name=p3 lab=VDD}
C {sg13g2_pr/sg13_lv_nmos.sym} 1340 -1010 0 0 {name=M2
l=0.13u
w=0.15u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {devices/iopin.sym} 1300 -1010 2 0 {name=p4 lab=G}
C {devices/iopin.sym} 1360 -1060 3 0 {name=p5 lab=D}
