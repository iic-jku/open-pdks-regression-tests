v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Cap. RF MIM} 1250 -1690 0 0 1 1 {hcenter=true}
N 1300 -960 1300 -940 {}
N 1300 -880 1300 -860 {}
N 1250 -910 1270 -910 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {devices/iopin.sym} 1300 -960 3 0 {name=p1 lab=C0}
C {devices/iopin.sym} 1300 -860 1 0 {name=p2 lab=C1}
C {sg13g2_pr/cap_rfcmim.sym} 1300 -910 0 0 {name=C1 
model=cap_rfcmim
lvs_model=rfcmim
w=10.0e-6
l=10.0e-6
wfeed=5.0e-6
spiceprefix=X}
C {devices/iopin.sym} 1250 -910 2 0 {name=p3 lab=CX}
