v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Res. res_xhigh_po_0p35} 1250 -1690 0 0 1 1 {hcenter=true}
N 1290 -880 1290 -860 {}
N 1290 -960 1290 -940 {}
N 1250 -910 1270 -910 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1290 -910 0 0 {name=R1
L=0.62
model=res_xhigh_po_0p35
spiceprefix=X
mult=1
}
C {devices/iopin.sym} 1290 -960 3 0 {name=p1 lab=R0}
C {devices/iopin.sym} 1290 -860 1 0 {name=p2 lab=R1}
C {devices/iopin.sym} 1250 -910 2 0 {name=p3 lab=B}
