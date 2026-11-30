v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {3.3 V and 6 V NFET and PFET with Shorted Terminals} 1250 -1690 0 0 1 1 {hcenter=true}
N 890 -980 890 -930 {}
N 890 -870 890 -820 {}
N 830 -900 850 -900 {}
N 830 -980 830 -900 {}
N 890 -900 1030 -900 {}
N 1030 -900 1030 -820 {}
N 1150 -980 1150 -930 {}
N 1150 -870 1150 -820 {}
N 1090 -900 1110 -900 {}
N 1090 -980 1090 -900 {}
N 1150 -900 1290 -900 {}
N 1290 -900 1290 -820 {}
N 1410 -980 1410 -930 {}
N 1410 -870 1410 -820 {}
N 1350 -900 1370 -900 {}
N 1350 -980 1350 -900 {}
N 1410 -900 1550 -900 {}
N 1550 -900 1550 -820 {}
N 1670 -980 1670 -930 {}
N 1670 -870 1670 -820 {}
N 1610 -900 1630 -900 {}
N 1610 -980 1610 -900 {}
N 1670 -900 1810 -900 {}
N 1810 -900 1810 -820 {}
N 770 -980 830 -980 {}
N 830 -980 890 -980 {}
N 890 -980 1090 -980 {}
N 1090 -980 1150 -980 {}
N 1150 -980 1350 -980 {}
N 1350 -980 1410 -980 {}
N 1410 -980 1610 -980 {}
N 1610 -980 1670 -980 {}
N 770 -820 890 -820 {}
N 890 -820 1030 -820 {}
N 1030 -820 1150 -820 {}
N 1150 -820 1290 -820 {}
N 1290 -820 1410 -820 {}
N 1410 -820 1550 -820 {}
N 1550 -820 1670 -820 {}
N 1670 -820 1810 -820 {}
N 770 -980 770 -820 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/nfet_03v3.sym} 870 -900 0 0 {name=M1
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 1130 -900 0 0 {name=M2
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
C {gf180mcu_fd_pr/nfet_06v0.sym} 1390 -900 0 0 {name=M3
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
C {gf180mcu_fd_pr/pfet_06v0.sym} 1650 -900 0 0 {name=M4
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
C {iopin.sym} 770 -980 2 0 {name=p1 lab=VDD}
