v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {6 V Native NFET with Drawn Guard Ring (Broken on Purpose: NAT.6)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1250 -910 1350 -910 {}
N 1250 -880 1250 -860 {}
N 1190 -910 1210 -910 {}
N 1250 -960 1250 -940 {}
N 1350 -910 1350 -880 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/nfet_06v0_nvt.sym} 1230 -910 0 0 {name=M1
L=1.80u
W=0.80u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_06v0_nvt
spiceprefix=X
}
C {iopin.sym} 1250 -960 3 0 {name=p1 lab=D}
C {iopin.sym} 1250 -860 1 0 {name=p2 lab=S}
C {iopin.sym} 1190 -910 2 0 {name=p3 lab=G}
C {iopin.sym} 1350 -880 1 0 {name=p4 lab=B}
