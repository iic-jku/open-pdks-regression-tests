v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {3.3 V NFET in a Deep N-Well} 1250 -1690 0 0 1 1 {hcenter=true}
N 1230 -920 1270 -920 {}
N 1270 -920 1270 -880 {}
N 1230 -880 1270 -880 {}
N 1230 -890 1230 -880 {}
N 1230 -880 1230 -870 {}
N 1310 -820 1330 -820 {}
N 1230 -970 1230 -950 {}
N 1170 -920 1190 -920 {}
N 1310 -1000 1330 -1000 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/nfet_03v3.sym} 1210 -920 0 0 {name=M1
L=0.70u
W=0.42u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {iopin.sym} 1230 -870 1 0 {name=p2 lab=S}
C {iopin.sym} 1330 -820 0 0 {name=p5 lab=VSS}
C {iopin.sym} 1230 -970 3 0 {name=p1 lab=D}
C {iopin.sym} 1170 -920 2 0 {name=p3 lab=G}
C {iopin.sym} 1330 -1000 0 0 {name=p4 lab=VDD}
