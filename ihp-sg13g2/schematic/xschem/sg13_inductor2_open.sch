v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Inductor with Two Turns (Broken on Purpose: Turns Not Connected)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -960 1260 -940 {}
N 1260 -880 1260 -860 {}
N 1290 -880 1310 -880 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Patrick Fath" rev=1.0 lock=true}
C {devices/iopin.sym} 1260 -960 3 0 {name=p1 lab=LA}
C {devices/iopin.sym} 1260 -860 1 0 {name=p2 lab=LB}
C {devices/iopin.sym} 1310 -880 0 0 {name=p3 lab=B}
C {sg13g2_pr/inductor.sym} 1260 -910 0 0 {name=L1
m=1
value=1n
footprint=1206
device=inductor
spiceprefix=X
w=4e-6
s=4e-6
d=52e-6
nr_r=2
}
