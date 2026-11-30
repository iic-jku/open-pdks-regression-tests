v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Antenna Diode dantenna} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -970 1260 -950 {}
N 1260 -890 1260 -850 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sg13g2_pr/dantenna.sym} 1260 -920 0 0 {name=D1
model=dantenna
l=0.78u
w=0.78u
spiceprefix=X
}
C {iopin.sym} 1260 -970 3 0 {name=p1 lab=C}
C {iopin.sym} 1260 -850 1 0 {name=p2 lab=B}
