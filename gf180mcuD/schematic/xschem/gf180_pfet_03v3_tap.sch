v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {3.3 V PFET with Bulk Tie} 1250 -1690 0 0 1 1 {hcenter=true}
N 1240 -960 1240 -930 {}
N 1240 -980 1240 -960 {}
N 1240 -900 1380 -900 {}
N 1380 -960 1380 -900 {}
N 1240 -960 1380 -960 {}
N 1240 -870 1240 -850 {}
N 1180 -900 1200 -900 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/pfet_03v3.sym} 1220 -900 0 0 {name=M1
L=0.28u
W=0.42u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {devices/iopin.sym} 1240 -980 3 0 {name=p1 lab=S}
C {devices/iopin.sym} 1240 -850 1 0 {name=p2 lab=D}
C {devices/iopin.sym} 1180 -900 2 0 {name=p3 lab=G}
