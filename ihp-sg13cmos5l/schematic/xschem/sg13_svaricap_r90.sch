v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {HV Varactor, Flat Layout Rotated by 90 Degrees} 1250 -1690 0 0 1 1 {hcenter=true}
N 1200 -900 1220 -900 {}
N 1260 -960 1260 -930 {}
N 1300 -900 1320 -900 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Patrick Fath" rev=1.0 lock=true}
C {devices/iopin.sym} 1200 -900 2 0 {name=p1 lab=G1}
C {devices/iopin.sym} 1260 -960 3 0 {name=p2 lab=W}
C {devices/iopin.sym} 1320 -900 0 0 {name=p3 lab=G2}
C {devices/iopin.sym} 1200 -860 2 0 {name=p4 lab=B}
C {sg13cmos5l_pr/sg13_svaricap.sym} 1260 -900 0 0 {name=C1
model=sg13_hv_svaricap
w=3.74u
l=0.3u
Nx=1
body=B
mm_ok=1
spiceprefix=X
}
