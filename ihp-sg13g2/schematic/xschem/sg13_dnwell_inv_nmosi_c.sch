v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {LV Inverter in an Isolated P-Well (isolbox) (Broken on Purpose: nmosi.c)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1350 -1050 1350 -970 {}
N 1290 -1080 1310 -1080 {}
N 1290 -1080 1290 -1010 {}
N 1290 -1010 1290 -940 {}
N 1290 -940 1310 -940 {}
N 1250 -1010 1290 -1010 {}
N 1350 -1130 1350 -1110 {}
N 1350 -1080 1450 -1080 {}
N 1350 -940 1470 -940 {}
N 1470 -940 1470 -880 {}
N 1350 -880 1470 -880 {}
N 1350 -910 1350 -880 {}
N 1350 -880 1350 -860 {}
N 1350 -860 1350 -840 {}
N 1170 -860 1350 -860 {}
N 1090 -800 1170 -800 {}
N 1170 -740 1170 -720 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sg13g2_pr/isolbox.sym} 1170 -800 0 0 {name=D1
model=isolbox
l=10.0u
w=10.0u
spiceprefix=X
}
C {devices/iopin.sym} 1170 -720 1 0 {name=p2 lab=VSS}
C {devices/iopin.sym} 1350 -840 1 0 {name=p1 lab=S}
C {devices/iopin.sym} 1090 -800 2 0 {name=p3 lab=VDD}
C {sg13g2_pr/sg13_lv_pmos.sym} 1330 -1080 0 0 {name=M1
l=0.13u
w=0.15u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 1330 -940 0 0 {name=M2
l=0.13u
w=0.15u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {devices/iopin.sym} 1250 -1010 2 0 {name=p4 lab=G}
C {devices/iopin.sym} 1350 -1130 3 0 {name=p5 lab=D}
C {devices/lab_pin.sym} 1450 -1080 2 0 {name=p6 sig_type=std_logic lab=VDD}
