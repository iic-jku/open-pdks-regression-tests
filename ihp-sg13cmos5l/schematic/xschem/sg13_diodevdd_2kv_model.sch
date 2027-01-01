v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {ESD Diode diodevdd_4kv (Broken on Purpose: Layout diodevdd_2kv)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1280 -960 1280 -940 {}
N 1220 -910 1250 -910 {}
N 1280 -880 1280 -860 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Patrick Fath" rev=1.0 lock=true}
C {devices/iopin.sym} 1280 -960 3 0 {name=p1 lab=VDD}
C {devices/iopin.sym} 1220 -910 2 0 {name=p2 lab=VSS}
C {devices/iopin.sym} 1280 -860 1 0 {name=p3 lab=PAD}
C {sg13cmos5l_pr/diodevdd_4kv.sym} 1280 -910 0 0 {name=D1
model=diodevdd_4kv
m=1
spiceprefix=X
}
