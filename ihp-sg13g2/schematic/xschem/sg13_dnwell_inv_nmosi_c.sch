v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {LV Inverter in an Isolated P-Well (isolbox) (Broken on Purpose: nmosi.c)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1430 -950 1430 -910 {}
N 1130 -990 1130 -970 {}
N 1010 -910 1130 -910 {}
N 1370 -980 1390 -980 {}
N 1370 -980 1370 -880 {}
N 1370 -880 1390 -880 {}
N 1430 -850 1430 -830 {}
N 1350 -880 1370 -880 {}
N 1430 -1030 1430 -1010 {}
N 1430 -980 1530 -980 {}
N 1430 -830 1430 -810 {}
N 1130 -850 1130 -810 {}
N 1190 -830 1190 -770 {}
N 1130 -990 1190 -990 {}
N 1190 -770 1530 -770 {}
N 1530 -880 1530 -770 {}
N 1430 -880 1530 -880 {}
N 1190 -830 1430 -830 {}
N 1190 -990 1190 -830 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sg13g2_pr/isolbox.sym} 1130 -910 0 0 {name=D1
model=isolbox
l=10.0u
w=10.0u
spiceprefix=X
}
C {iopin.sym} 1130 -810 1 0 {name=p2 lab=VSS}
C {iopin.sym} 1430 -810 1 0 {name=p1 lab=S}
C {iopin.sym} 1010 -910 2 0 {name=p3 lab=VDD}
C {sg13g2_pr/sg13_lv_pmos.sym} 1410 -980 0 0 {name=M1
l=0.13u
w=0.15u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 1410 -880 0 0 {name=M2
l=0.13u
w=0.15u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {iopin.sym} 1350 -880 2 0 {name=p4 lab=G}
C {iopin.sym} 1430 -1030 3 0 {name=p5 lab=D}
C {lab_pin.sym} 1530 -980 2 0 {name=p6 sig_type=std_logic lab=VDD}
