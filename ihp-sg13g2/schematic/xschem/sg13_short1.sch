v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {LV and HV NMOS and PMOS with Shorted Terminals} 1250 -1690 0 0 1 1 {hcenter=true}
N 1310 -940 1520 -940 {}
N 1480 -880 1520 -880 {}
N 1060 -910 1100 -880 {}
N 1100 -910 1100 -880 {}
N 1240 -910 1240 -880 {}
N 1200 -880 1240 -880 {}
N 1380 -910 1380 -880 {}
N 1340 -880 1380 -880 {}
N 1520 -910 1520 -880 {}
N 1480 -910 1480 -880 {}
N 1380 -880 1480 -880 {}
N 1340 -910 1340 -880 {}
N 1310 -880 1340 -880 {}
N 1200 -910 1200 -880 {}
N 1100 -880 1200 -880 {}
N 1310 -940 1310 -880 {}
N 1100 -940 1310 -940 {}
N 1240 -880 1310 -880 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sg13g2_pr/sg13_hv_nmos.sym} 1220 -910 0 0 {name=M1
l=0.45u
w=0.3u
 ng=1
 m=1
  mm_ok=1
 model=sg13_hv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_hv_pmos.sym} 1500 -910 0 0 {name=M2
l=0.4u
w=0.3u
 ng=1
 m=1
  mm_ok=1
 model=sg13_hv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 1080 -910 0 0 {name=M3
l=0.13u
w=0.15u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 1360 -910 0 0 {name=M4
l=0.13u
w=0.15u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {iopin.sym} 1060 -910 2 0 {name=p1 lab=VDD}
