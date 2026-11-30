v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {10 V Asymmetric NFET (LDMOS, no Layout)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1170 -920 1210 -920 {}
N 1250 -1000 1250 -950 {}
N 1250 -920 1350 -920 {}
N 1250 -890 1250 -820 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {iopin.sym} 1170 -920 2 0 {name=p2 lab=G}
C {iopin.sym} 1250 -820 1 0 {name=p3 lab=D}
C {iopin.sym} 1250 -1000 3 0 {name=p4 lab=S}
C {iopin.sym} 1350 -920 0 0 {name=p1 lab=B}
C {gf180mcu_fd_pr/nfet_10v0_asym.sym} 1230 -920 0 0 {name=M2
L=0.60u
W=25u
nf=1
m=1
ad="'W * 1.48u'"
pd="'2 * (W + 1.48u)'"
as="'W * 0.48u'"
ps="'2 * (W + 0.48u)'"
nrd=0 nrs=0
sa=0 sb=0 sd=0
model=nfet_10v0_asym
spiceprefix=X
}
