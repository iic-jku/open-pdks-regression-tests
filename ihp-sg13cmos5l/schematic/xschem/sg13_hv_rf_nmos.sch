v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {HV RF NMOS} 1250 -1690 0 0 1 1 {hcenter=true}
N 1250 -930 1350 -930 {}
N 1250 -900 1250 -880 {}
N 1190 -930 1210 -930 {}
N 1250 -980 1250 -960 {}
N 1350 -930 1350 -840 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {iopin.sym} 1250 -980 3 0 {name=p1 lab=D}
C {iopin.sym} 1250 -880 1 0 {name=p2 lab=S}
C {iopin.sym} 1190 -930 2 0 {name=p3 lab=G}
C {iopin.sym} 1350 -840 1 0 {name=p4 lab=B}
C {sg13g2_pr/sg13_hv_rf_nmos.sym} 1230 -930 0 0 {name=M1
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
