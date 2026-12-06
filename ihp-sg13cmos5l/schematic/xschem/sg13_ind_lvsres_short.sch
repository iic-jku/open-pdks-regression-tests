v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Res. lvsres on a Spiral Inductor (Broken on Purpose: No lvsres, LA Shorted to LB)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -1040 1260 -1000 {}
N 1260 -940 1260 -880 {}
N 1260 -820 1260 -780 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Simon Dorrer" rev=1.0 lock=true}
C {sg13cmos5l_pr/lvsres.sym} 1260 -1000 0 0 {name=R1
w=4e-6
l=1.64e-6
spiceprefix=R
layer=TopMetal1
model=lvsres
}
C {sg13cmos5l_pr/lvsres.sym} 1260 -880 0 0 {name=R2
w=4e-6
l=1e-6
spiceprefix=R
layer=Metal4
model=lvsres
}
C {devices/iopin.sym} 1260 -1040 3 0 {name=p1 lab=LA}
C {devices/iopin.sym} 1260 -780 1 0 {name=p2 lab=LB}
