v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {HV RF NMOS} 1250 -1690 0 0 1 1 {hcenter=true}
N 1240 -960 1240 -940 {}
N 1240 -880 1240 -860 {}
N 1180 -910 1200 -910 {}
N 1240 -910 1340 -910 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {devices/iopin.sym} 1240 -960 3 0 {name=p1 lab=D}
C {devices/iopin.sym} 1240 -860 1 0 {name=p2 lab=S}
C {devices/iopin.sym} 1180 -910 2 0 {name=p3 lab=G}
C {devices/iopin.sym} 1340 -910 0 0 {name=p4 lab=B}
C {sg13g2_pr/sg13_hv_rf_nmos.sym} 1220 -910 0 0 {name=M1
l=0.72u
w=1.0u
ng=1
 m=1
 rfmode=1
  mm_ok=1
 model=sg13_hv_nmos
lvs_model=rfnmoshv
spiceprefix=X
}
