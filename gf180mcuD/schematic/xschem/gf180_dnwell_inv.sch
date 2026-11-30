v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {3.3 V Inverter in a Deep N-Well} 1250 -1690 0 0 1 1 {hcenter=true}
N 1250 -940 1250 -900 {}
N 1250 -870 1290 -870 {}
N 1290 -870 1290 -830 {}
N 1250 -830 1290 -830 {}
N 1250 -840 1250 -830 {}
N 1250 -830 1250 -820 {}
N 1330 -770 1350 -770 {}
N 1250 -1020 1250 -1000 {}
N 1250 -970 1330 -970 {}
N 1170 -970 1210 -970 {}
N 1170 -870 1210 -870 {}
N 1170 -970 1170 -920 {}
N 1170 -920 1170 -870 {}
N 1150 -920 1170 -920 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/nfet_03v3.sym} 1230 -870 0 0 {name=M1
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
C {iopin.sym} 1250 -820 1 0 {name=p2 lab=S}
C {iopin.sym} 1350 -770 0 0 {name=p5 lab=VSS}
C {gf180mcu_fd_pr/pfet_03v3.sym} 1230 -970 0 0 {name=M2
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
C {iopin.sym} 1250 -1020 3 0 {name=p1 lab=D}
C {iopin.sym} 1150 -920 2 0 {name=p3 lab=G}
C {iopin.sym} 1330 -970 0 0 {name=p4 lab=VDD}
