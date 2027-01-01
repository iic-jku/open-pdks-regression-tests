v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {MOS Cap. PMOS (Broken on Purpose: G and B Shorted)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -960 1260 -940 {}
N 1260 -880 1260 -860 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Patrick Fath" rev=1.0 lock=true}
C {devices/iopin.sym} 1260 -960 3 0 {name=p1 lab=G}
C {devices/iopin.sym} 1260 -860 1 0 {name=p2 lab=B}
C {sg13cmos5l_pr/moscap_p.sym} 1260 -940 0 0 {name=C1
model=sg13_moscap_p
w=1.0u
l=1.0u
m=1
mm_ok=1
spiceprefix=X
}
