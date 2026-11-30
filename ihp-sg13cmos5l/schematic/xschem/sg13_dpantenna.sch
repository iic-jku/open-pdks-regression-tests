v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Antenna Diode dpantenna} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -870 1260 -850 {}
N 1260 -970 1260 -930 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {iopin.sym} 1260 -850 1 0 {name=p1 lab=A}
C {iopin.sym} 1260 -970 3 0 {name=p2 lab=B}
C {sg13g2_pr/dpantenna.sym} 1260 -900 0 0 {name=D1
model=dpantenna
l=0.78u
w=0.78u
spiceprefix=X
}
