v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {3.3 V and 6 V NFET and PFET with Shorted Terminals} 1250 -1690 0 0 1 1 {hcenter=true}
N 980 -910 1000 -910 {}
N 1040 -910 1060 -910 {}
N 1220 -910 1240 -910 {}
N 1280 -910 1300 -910 {}
N 1460 -910 1480 -910 {}
N 1520 -910 1540 -910 {}
N 1700 -910 1720 -910 {}
N 1760 -910 1780 -910 {}
N 780 -910 820 -910 {}
N 1040 -880 1040 -850 {}
N 900 -850 1040 -850 {}
N 900 -910 900 -850 {}
N 1040 -850 1280 -850 {}
N 1280 -880 1280 -850 {}
N 1280 -850 1520 -850 {}
N 1520 -880 1520 -850 {}
N 1520 -850 1760 -850 {}
N 1760 -880 1760 -850 {}
N 1780 -910 1800 -910 {}
N 1800 -910 1800 -850 {}
N 1760 -850 1800 -850 {}
N 900 -970 900 -910 {}
N 900 -970 1760 -970 {}
N 1760 -970 1760 -940 {}
N 1520 -970 1520 -940 {}
N 1280 -970 1280 -940 {}
N 1040 -970 1040 -940 {}
N 980 -970 980 -910 {}
N 820 -910 900 -910 {}
N 1060 -910 1080 -910 {}
N 1080 -910 1080 -850 {}
N 1300 -910 1320 -910 {}
N 1320 -910 1320 -850 {}
N 1540 -910 1560 -910 {}
N 1560 -910 1560 -850 {}
N 1700 -960 1700 -910 {}
N 1700 -970 1700 -960 {}
N 1460 -970 1460 -910 {}
N 1220 -970 1220 -910 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/nfet_03v3.sym} 1020 -910 0 0 {name=M1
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 1260 -910 0 0 {name=M2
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
C {gf180mcu_fd_pr/nfet_06v0.sym} 1500 -910 0 0 {name=M3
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
model=nfet_06v0
spiceprefix=X
}
C {gf180mcu_fd_pr/pfet_06v0.sym} 1740 -910 0 0 {name=M4
L=0.55u
W=0.42u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0
spiceprefix=X
}
C {iopin.sym} 780 -910 2 0 {name=p1 lab=VDD}
