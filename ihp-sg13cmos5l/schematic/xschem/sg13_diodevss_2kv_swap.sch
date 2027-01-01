v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {ESD Diode diodevss_2kv (Broken on Purpose: VDD and VSS Swapped)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1280 -960 1280 -940 {}
N 1220 -910 1250 -910 {}
N 1280 -880 1280 -860 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Patrick Fath" rev=1.0 lock=true}
C {devices/iopin.sym} 1280 -960 3 0 {name=p1 lab=PAD}
C {devices/iopin.sym} 1220 -910 2 0 {name=p2 lab=VSS}
C {devices/iopin.sym} 1280 -860 1 0 {name=p3 lab=VDD}
C {sg13cmos5l_pr/diodevss_2kv.sym} 1280 -910 0 0 {name=D1
model=diodevss_2kv
m=1
spiceprefix=X
}
