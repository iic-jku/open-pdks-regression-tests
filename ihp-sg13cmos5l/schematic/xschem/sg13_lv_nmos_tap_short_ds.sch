v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {LV NMOS with Substrate Tap (Broken on Purpose: Drain Shorted to Source)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1250 -910 1350 -910 {}
N 1250 -880 1250 -860 {}
N 1190 -910 1210 -910 {}
N 1250 -960 1250 -940 {}
N 1350 -910 1350 -880 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sg13g2_pr/sg13_lv_nmos.sym} 1230 -910 0 0 {name=M1
l=0.13u
w=0.15u
ng=1
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {iopin.sym} 1250 -960 3 0 {name=p1 lab=D}
C {iopin.sym} 1250 -860 1 0 {name=p2 lab=S}
C {iopin.sym} 1190 -910 2 0 {name=p3 lab=G}
C {iopin.sym} 1350 -880 1 0 {name=p4 lab=B}
