v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {LV NMOS with Substrate Tap and Bond Pad (Broken on Purpose: Layout without Pad)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1240 -960 1240 -940 {}
N 1240 -960 1300 -960 {}
N 1240 -880 1240 -860 {}
N 1180 -910 1200 -910 {}
N 1240 -910 1340 -910 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sg13g2_pr/sg13_lv_nmos.sym} 1220 -910 0 0 {name=M1
l=0.13u
w=0.15u
ng=1
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {devices/iopin.sym} 1300 -960 0 0 {name=p1 lab=D}
C {devices/iopin.sym} 1240 -860 1 0 {name=p2 lab=S}
C {devices/iopin.sym} 1180 -910 2 0 {name=p3 lab=G}
C {devices/iopin.sym} 1340 -910 0 0 {name=p4 lab=B}
C {sg13cmos5l_pr/bondpad.sym} 1240 -1000 0 0 {name=X1
model=bondpad
size=80u
shape=0
padtype=0
spiceprefix=X
}
