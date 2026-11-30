v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Combined Test Cell with the MIM on Top} 1250 -1690 0 0 1 1 {hcenter=true}
N 350 -1260 350 -1200 {}
N 350 -1200 350 -1140 {}
N 350 -1200 730 -1200 {}
N 730 -1200 730 -1110 {}
N 730 -1200 1210 -1200 {}
N 1210 -1200 1210 -1140 {}
N 350 -680 350 -620 {}
N 350 -620 350 -560 {}
N 730 -710 730 -620 {}
N 350 -620 730 -620 {}
N 730 -1050 730 -1000 {}
N 730 -940 730 -880 {}
N 730 -820 730 -770 {}
N 1430 -1040 1430 -910 {}
N 1670 -1040 1670 -910 {}
N 1430 -910 1430 -780 {}
N 1670 -910 1670 -780 {}
N 1910 -910 1910 -780 {}
N 2150 -910 2150 -780 {}
N 1430 -910 1670 -910 {}
N 1670 -910 1910 -910 {}
N 1910 -910 2150 -910 {}
N 2150 -910 2250 -910 {}
N 290 -1290 310 -1290 {}
N 290 -1290 290 -1200 {}
N 290 -1200 290 -1110 {}
N 290 -1110 310 -1110 {}
N 230 -1200 290 -1200 {}
N 350 -1290 490 -1290 {}
N 490 -1350 490 -1290 {}
N 350 -1350 490 -1350 {}
N 350 -1350 350 -1320 {}
N 350 -1110 490 -1110 {}
N 490 -1110 490 -1050 {}
N 350 -1050 490 -1050 {}
N 350 -1080 350 -1050 {}
N 290 -710 310 -710 {}
N 290 -710 290 -620 {}
N 290 -620 290 -530 {}
N 290 -530 310 -530 {}
N 230 -620 290 -620 {}
N 350 -710 490 -710 {}
N 490 -770 490 -710 {}
N 350 -770 490 -770 {}
N 350 -770 350 -740 {}
N 350 -530 490 -530 {}
N 490 -530 490 -470 {}
N 350 -470 490 -470 {}
N 350 -500 350 -470 {}
N 350 -1470 350 -1350 {}
N 350 -470 350 -350 {}
N 350 -1050 350 -1030 {}
N 350 -790 350 -770 {}
N 230 -1200 230 -910 {}
N 230 -910 230 -620 {}
N 170 -910 230 -910 {}
N 750 -970 810 -970 {}
N 750 -850 810 -850 {}
N 750 -740 810 -740 {}
N 810 -970 810 -850 {}
N 810 -850 810 -740 {}
N 810 -740 810 -350 {}
N 1210 -1080 1210 -1060 {}
N 1430 -1470 1430 -1100 {}
N 1370 -1070 1390 -1070 {}
N 1370 -1470 1370 -1070 {}
N 1430 -1070 1570 -1070 {}
N 1570 -1470 1570 -1070 {}
N 1670 -1470 1670 -1100 {}
N 1430 -720 1430 -350 {}
N 1370 -750 1390 -750 {}
N 1370 -750 1370 -350 {}
N 1430 -750 1570 -750 {}
N 1570 -750 1570 -350 {}
N 1670 -720 1670 -350 {}
N 1610 -750 1630 -750 {}
N 1610 -750 1610 -350 {}
N 1670 -750 1810 -750 {}
N 1810 -750 1810 -350 {}
N 1910 -720 1910 -350 {}
N 1850 -750 1870 -750 {}
N 1850 -750 1850 -350 {}
N 1910 -750 2050 -750 {}
N 2050 -750 2050 -350 {}
N 2150 -720 2150 -350 {}
N 2290 -1470 2290 -940 {}
N 2290 -880 2290 -350 {}
N 2290 -910 2430 -910 {}
N 2430 -910 2430 -350 {}
N 150 -1470 350 -1470 {}
N 350 -1470 1370 -1470 {}
N 1370 -1470 1430 -1470 {}
N 1430 -1470 1570 -1470 {}
N 1570 -1470 1670 -1470 {}
N 1670 -1470 2290 -1470 {}
N 150 -350 350 -350 {}
N 350 -350 810 -350 {}
N 810 -350 1370 -350 {}
N 1370 -350 1430 -350 {}
N 1430 -350 1570 -350 {}
N 1570 -350 1610 -350 {}
N 1610 -350 1670 -350 {}
N 1670 -350 1810 -350 {}
N 1810 -350 1850 -350 {}
N 1850 -350 1910 -350 {}
N 1910 -350 2050 -350 {}
N 2050 -350 2150 -350 {}
N 2150 -350 2290 -350 {}
N 2290 -350 2430 -350 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/nfet_03v3.sym} 330 -1110 0 0 {name=M1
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 330 -1290 0 0 {name=M2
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
C {gf180mcu_fd_pr/nfet_06v0.sym} 330 -530 0 0 {name=M3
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
C {gf180mcu_fd_pr/pfet_06v0.sym} 330 -710 0 0 {name=M4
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
C {gf180mcu_fd_pr/nfet_05v0.sym} 1410 -750 0 0 {name=M5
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
C {gf180mcu_fd_pr/pfet_05v0.sym} 1410 -1070 0 0 {name=M6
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
C {gf180mcu_fd_pr/nfet_06v0_nvt.sym} 1650 -750 0 0 {name=M7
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
C {gf180mcu_fd_pr/diode_nd2ps_03v3.sym} 2150 -750 2 1 {name=D1
model=diode_nd2ps_03v3
r_w=0.36u
r_l=0.565u
m=1
}
C {gf180mcu_fd_pr/diode_pd2nw_03v3.sym} 1670 -1070 2 1 {name=D2
model=diode_pd2nw_03v3
r_w=0.36u
r_l=0.565u
m=1
}
C {gf180mcu_fd_pr/ppolyf_u.sym} 730 -740 2 0 {name=R1
W=0.8u
L=0.8u
model=ppolyf_u
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/npolyf_u.sym} 730 -850 2 0 {name=R2
W=0.8u
L=0.8u
model=npolyf_u
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 730 -970 2 0 {name=R3
W=1u
L=1u
model=ppolyf_u_1k
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} 730 -1080 2 1 {name=C1
W=46u
L=46u
model=cap_mim_2f0fF
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/cap_nmos_03v3.sym} 1210 -1110 0 0 {name=C2
W=1u
L=1u
model=cap_nmos_03v3
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/npn_00p54x02p00.sym} 2270 -910 0 0 {name=Q1
model=npn_00p54x02p00
spiceprefix=X
m=1
lvs_format="@name @pinlist @model"
}
C {gf180mcu_fd_pr/nfet_03v3.sym} 1890 -750 0 0 {name=M8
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
C {devices/iopin.sym} 150 -1470 2 0 {name=p1 lab=VDD}
C {devices/iopin.sym} 150 -350 2 0 {name=p2 lab=VSS}
C {devices/iopin.sym} 170 -910 2 0 {name=p3 lab=G}
C {devices/lab_pin.sym} 350 -1030 0 0 {name=l1 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 350 -790 0 0 {name=l2 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1210 -1060 0 0 {name=l3 sig_type=std_logic lab=VSS}
