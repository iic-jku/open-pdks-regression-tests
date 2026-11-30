v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Combined Test Cell with the MIM on Top} 1250 -1690 0 0 1 1 {hcenter=true}
N 370 -1260 370 -1200 {}
N 370 -1200 370 -1140 {}
N 370 -1200 750 -1200 {}
N 750 -1200 750 -1110 {}
N 750 -1200 1230 -1200 {}
N 1230 -1200 1230 -1140 {}
N 370 -680 370 -620 {}
N 370 -620 370 -560 {}
N 750 -710 750 -620 {}
N 370 -620 750 -620 {}
N 750 -1050 750 -1000 {}
N 750 -940 750 -880 {}
N 750 -820 750 -770 {}
N 1450 -1040 1450 -910 {}
N 1690 -1040 1690 -910 {}
N 1450 -910 1450 -780 {}
N 1690 -910 1690 -780 {}
N 1930 -910 1930 -780 {}
N 2170 -910 2170 -780 {}
N 1450 -910 1690 -910 {}
N 1690 -910 1930 -910 {}
N 1930 -910 2170 -910 {}
N 2170 -910 2270 -910 {}
N 310 -1290 330 -1290 {}
N 310 -1290 310 -1200 {}
N 310 -1200 310 -1110 {}
N 310 -1110 330 -1110 {}
N 250 -1200 310 -1200 {}
N 370 -1290 510 -1290 {}
N 510 -1350 510 -1290 {}
N 370 -1350 510 -1350 {}
N 370 -1350 370 -1320 {}
N 370 -1110 510 -1110 {}
N 510 -1110 510 -1050 {}
N 370 -1050 510 -1050 {}
N 370 -1080 370 -1050 {}
N 310 -710 330 -710 {}
N 310 -710 310 -620 {}
N 310 -620 310 -530 {}
N 310 -530 330 -530 {}
N 250 -620 310 -620 {}
N 370 -710 510 -710 {}
N 510 -770 510 -710 {}
N 370 -770 510 -770 {}
N 370 -770 370 -740 {}
N 370 -530 510 -530 {}
N 510 -530 510 -470 {}
N 370 -470 510 -470 {}
N 370 -500 370 -470 {}
N 370 -1470 370 -1350 {}
N 370 -470 370 -350 {}
N 370 -1050 370 -1030 {}
N 370 -790 370 -770 {}
N 250 -1200 250 -910 {}
N 250 -910 250 -620 {}
N 190 -910 250 -910 {}
N 770 -970 830 -970 {}
N 770 -850 830 -850 {}
N 770 -740 830 -740 {}
N 830 -970 830 -850 {}
N 830 -850 830 -740 {}
N 830 -740 830 -350 {}
N 1230 -1080 1230 -1060 {}
N 1450 -1470 1450 -1100 {}
N 1390 -1070 1410 -1070 {}
N 1390 -1470 1390 -1070 {}
N 1450 -1070 1590 -1070 {}
N 1590 -1470 1590 -1070 {}
N 1690 -1470 1690 -1100 {}
N 1450 -720 1450 -350 {}
N 1390 -750 1410 -750 {}
N 1390 -750 1390 -350 {}
N 1450 -750 1590 -750 {}
N 1590 -750 1590 -350 {}
N 1690 -720 1690 -350 {}
N 1630 -750 1650 -750 {}
N 1630 -750 1630 -350 {}
N 1690 -750 1830 -750 {}
N 1830 -750 1830 -350 {}
N 1930 -720 1930 -350 {}
N 1870 -750 1890 -750 {}
N 1870 -750 1870 -350 {}
N 1930 -750 2070 -750 {}
N 2070 -750 2070 -350 {}
N 2170 -720 2170 -350 {}
N 2310 -1470 2310 -940 {}
N 2310 -880 2310 -350 {}
N 2310 -910 2410 -910 {}
N 2410 -910 2410 -350 {}
N 170 -1470 370 -1470 {}
N 370 -1470 1390 -1470 {}
N 1390 -1470 1450 -1470 {}
N 1450 -1470 1590 -1470 {}
N 1590 -1470 1690 -1470 {}
N 1690 -1470 2310 -1470 {}
N 170 -350 370 -350 {}
N 370 -350 830 -350 {}
N 830 -350 1390 -350 {}
N 1390 -350 1450 -350 {}
N 1450 -350 1590 -350 {}
N 1590 -350 1630 -350 {}
N 1630 -350 1690 -350 {}
N 1690 -350 1830 -350 {}
N 1830 -350 1870 -350 {}
N 1870 -350 1930 -350 {}
N 1930 -350 2070 -350 {}
N 2070 -350 2170 -350 {}
N 2170 -350 2310 -350 {}
N 2310 -350 2410 -350 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/nfet_03v3.sym} 350 -1110 0 0 {name=M1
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 350 -1290 0 0 {name=M2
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
C {gf180mcu_fd_pr/nfet_06v0.sym} 350 -530 0 0 {name=M3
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
C {gf180mcu_fd_pr/pfet_06v0.sym} 350 -710 0 0 {name=M4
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
C {gf180mcu_fd_pr/nfet_05v0.sym} 1430 -750 0 0 {name=M5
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
C {gf180mcu_fd_pr/pfet_05v0.sym} 1430 -1070 0 0 {name=M6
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
C {gf180mcu_fd_pr/nfet_06v0_nvt.sym} 1670 -750 0 0 {name=M7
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
C {gf180mcu_fd_pr/diode_nd2ps_03v3.sym} 2170 -750 2 1 {name=D1
model=diode_nd2ps_03v3
r_w=0.36u
r_l=0.565u
m=1
}
C {gf180mcu_fd_pr/diode_pd2nw_03v3.sym} 1690 -1070 2 1 {name=D2
model=diode_pd2nw_03v3
r_w=0.36u
r_l=0.565u
m=1
}
C {gf180mcu_fd_pr/ppolyf_u.sym} 750 -740 2 0 {name=R1
W=0.8u
L=0.8u
model=ppolyf_u
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/npolyf_u.sym} 750 -850 2 0 {name=R2
W=0.8u
L=0.8u
model=npolyf_u
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 750 -970 2 0 {name=R3
W=1u
L=1u
model=ppolyf_u_1k
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} 750 -1080 2 1 {name=C1
W=46u
L=46u
model=cap_mim_2f0fF
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/cap_nmos_03v3.sym} 1230 -1110 0 0 {name=C2
W=1u
L=1u
model=cap_nmos_03v3
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/npn_00p54x02p00.sym} 2290 -910 0 0 {name=Q1
model=npn_00p54x02p00
spiceprefix=X
m=1
lvs_format="@name @pinlist @model"
}
C {gf180mcu_fd_pr/nfet_03v3.sym} 1910 -750 0 0 {name=M8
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
C {iopin.sym} 170 -1470 2 0 {name=p1 lab=VDD}
C {iopin.sym} 170 -350 2 0 {name=p2 lab=VSS}
C {iopin.sym} 190 -910 2 0 {name=p3 lab=G}
C {lab_pin.sym} 370 -1030 3 0 {name=l1 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 370 -790 1 0 {name=l2 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1230 -1060 3 0 {name=l3 sig_type=std_logic lab=VSS}
