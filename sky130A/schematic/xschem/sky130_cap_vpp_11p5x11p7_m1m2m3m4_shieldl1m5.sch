v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Cap. VPP 11.5 x 11.7 um, M1 to M4, Shield L1 M5} 1250 -1690 0 0 1 1 {hcenter=true}
N 1290 -960 1290 -940 {}
N 1290 -880 1290 -860 {}
N 1250 -900 1270 -900 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/vpp_cap.sym} 1290 -910 0 0 {name=C1
model=cap_vpp_11p5x11p7_m1m2m3m4_shieldl1m5
mult=1
spiceprefix=X
}
C {devices/iopin.sym} 1290 -960 3 0 {name=p1 lab=C0}
C {devices/iopin.sym} 1290 -860 1 0 {name=p2 lab=C1}
C {devices/iopin.sym} 1250 -900 2 0 {name=p3 lab=B}
