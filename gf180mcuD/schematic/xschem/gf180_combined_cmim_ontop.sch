v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Combined Test Cell with the MIM on Top} 1250 -1690 0 0 1 1 {hcenter=true}
N 840 -1150 840 -1120 {}
N 840 -1120 840 -1090 {}
N 840 -1120 960 -1120 {}
N 960 -1120 1080 -1120 {}
N 1080 -1140 1080 -1120 {}
N 840 -850 840 -820 {}
N 840 -820 840 -790 {}
N 840 -820 1200 -820 {}
N 1200 -900 1200 -820 {}
N 1080 -1200 1200 -1200 {}
N 1200 -1140 1200 -1080 {}
N 1200 -1020 1200 -960 {}
N 1400 -1070 1400 -960 {}
N 1400 -960 1400 -810 {}
N 1500 -1070 1500 -960 {}
N 1500 -960 1500 -810 {}
N 1620 -960 1620 -810 {}
N 1720 -960 1720 -810 {}
N 1400 -960 1500 -960 {}
N 1500 -960 1620 -960 {}
N 1620 -960 1720 -960 {}
N 1720 -960 1820 -960 {}
N 700 -1280 840 -1280 {}
N 840 -1280 1360 -1280 {}
N 1360 -1280 1400 -1280 {}
N 1400 -1280 1500 -1280 {}
N 1500 -1280 1860 -1280 {}
N 700 -540 840 -540 {}
N 840 -540 1240 -540 {}
N 1240 -540 1360 -540 {}
N 1360 -540 1400 -540 {}
N 1400 -540 1460 -540 {}
N 1460 -540 1500 -540 {}
N 1500 -540 1580 -540 {}
N 1580 -540 1620 -540 {}
N 1620 -540 1720 -540 {}
N 1720 -540 1860 -540 {}
N 700 -980 760 -980 {}
N 760 -1180 760 -1060 {}
N 760 -1060 760 -980 {}
N 760 -980 760 -880 {}
N 760 -880 760 -760 {}
N 760 -1180 800 -1180 {}
N 760 -1060 800 -1060 {}
N 760 -880 800 -880 {}
N 760 -760 800 -760 {}
N 840 -1280 840 -1210 {}
N 840 -1030 840 -1010 {}
N 840 -930 840 -910 {}
N 840 -730 840 -540 {}
N 960 -1060 960 -1040 {}
N 1220 -1170 1240 -1170 {}
N 1220 -1050 1240 -1050 {}
N 1220 -930 1240 -930 {}
N 1240 -1170 1240 -1050 {}
N 1240 -1050 1240 -930 {}
N 1240 -930 1240 -540 {}
N 1400 -1280 1400 -1130 {}
N 1360 -1280 1360 -1100 {}
N 1500 -1280 1500 -1130 {}
N 1360 -780 1360 -540 {}
N 1400 -750 1400 -540 {}
N 1460 -780 1460 -540 {}
N 1500 -750 1500 -540 {}
N 1580 -780 1580 -540 {}
N 1620 -750 1620 -540 {}
N 1720 -750 1720 -540 {}
N 1860 -1280 1860 -990 {}
N 1860 -930 1860 -540 {}
N 1860 -960 1870 -960 {}
N 1870 -960 1870 -930 {}
N 1860 -930 1870 -930 {}
N 840 -1180 850 -1180 {}
N 850 -1210 850 -1180 {}
N 840 -1210 850 -1210 {}
N 840 -1060 850 -1060 {}
N 850 -1060 850 -1030 {}
N 840 -1030 850 -1030 {}
N 840 -880 850 -880 {}
N 850 -910 850 -880 {}
N 840 -910 850 -910 {}
N 840 -760 850 -760 {}
N 850 -760 850 -730 {}
N 840 -730 850 -730 {}
N 1400 -1100 1410 -1100 {}
N 1410 -1130 1410 -1100 {}
N 1400 -1130 1410 -1130 {}
N 1400 -780 1410 -780 {}
N 1410 -780 1410 -750 {}
N 1400 -750 1410 -750 {}
N 1500 -780 1510 -780 {}
N 1510 -780 1510 -750 {}
N 1500 -750 1510 -750 {}
N 1620 -780 1630 -780 {}
N 1630 -780 1630 -750 {}
N 1620 -750 1630 -750 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/nfet_03v3.sym} 820 -1060 0 0 {name=M1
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 820 -1180 0 0 {name=M2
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
C {gf180mcu_fd_pr/nfet_06v0.sym} 820 -760 0 0 {name=M3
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
C {gf180mcu_fd_pr/pfet_06v0.sym} 820 -880 0 0 {name=M4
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
C {gf180mcu_fd_pr/nfet_05v0.sym} 1380 -780 0 0 {name=M5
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
model=nfet_05v0
spiceprefix=X
}
C {gf180mcu_fd_pr/pfet_05v0.sym} 1380 -1100 0 0 {name=M6
L=0.50u
W=0.42u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {gf180mcu_fd_pr/nfet_06v0_nvt.sym} 1480 -780 0 0 {name=M7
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
C {gf180mcu_fd_pr/diode_nd2ps_03v3.sym} 1720 -780 2 0 {name=D1
model=diode_nd2ps_03v3
r_w=0.36u
r_l=0.565u
m=1
}
C {gf180mcu_fd_pr/diode_pd2nw_03v3.sym} 1500 -1100 2 0 {name=D2
model=diode_pd2nw_03v3
r_w=0.36u
r_l=0.565u
m=1
}
C {gf180mcu_fd_pr/ppolyf_u.sym} 1200 -930 2 0 {name=R1
W=0.8u
L=0.8u
model=ppolyf_u
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/npolyf_u.sym} 1200 -1050 2 0 {name=R2
W=0.8u
L=0.8u
model=npolyf_u
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1200 -1170 2 0 {name=R3
W=1u
L=1u
model=ppolyf_u_1k
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} 1080 -1170 0 0 {name=C1
W=46u
L=46u
model=cap_mim_2f0fF
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/cap_nmos_03v3.sym} 960 -1090 0 0 {name=C2
W=1u
L=1u
model=cap_nmos_03v3
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/npn_00p54x02p00.sym} 1840 -960 0 0 {name=Q1
model=npn_00p54x02p00
spiceprefix=X
m=1
lvs_format="@name @pinlist @model"
}
C {gf180mcu_fd_pr/nfet_03v3.sym} 1600 -780 0 0 {name=M8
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
C {iopin.sym} 700 -1280 2 0 {name=p1 lab=VDD}
C {iopin.sym} 700 -540 2 0 {name=p2 lab=VSS}
C {iopin.sym} 700 -980 2 0 {name=p3 lab=G}
C {lab_pin.sym} 840 -1010 3 0 {name=l1 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 840 -930 1 0 {name=l2 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 960 -1040 3 0 {name=l3 sig_type=std_logic lab=VSS}
