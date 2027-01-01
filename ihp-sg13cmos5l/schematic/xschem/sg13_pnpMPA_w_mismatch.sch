v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {PNP BJT pnpMPA (Broken on Purpose: Layout W 0.7 um)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1290 -960 1290 -940 {}
N 1230 -910 1250 -910 {}
N 1290 -880 1290 -860 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Priyanshu Patel" rev=1.0 lock=true}
C {devices/iopin.sym} 1290 -960 3 0 {name=p3 lab=E}
C {devices/iopin.sym} 1230 -910 2 0 {name=p2 lab=B}
C {devices/iopin.sym} 1290 -860 1 0 {name=p1 lab=C}
C {sg13cmos5l_pr/pnpMPA.sym} 1270 -910 0 0 {name=Q1
model=pnpMPA
spiceprefix=X
w=1.0e-6
l=2.0e-6
m=1
}
