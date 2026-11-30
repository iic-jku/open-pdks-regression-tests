v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Combined Test Cell} 1250 -1690 0 0 1 1 {hcenter=true}
N 370 -1260 370 -1200 {}
N 370 -1200 370 -1140 {}
N 370 -1200 750 -1200 {}
N 750 -1200 750 -1110 {}
N 750 -1200 1230 -1200 {}
N 1230 -1260 1230 -1200 {}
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
N 370 -680 370 -620 {}
N 370 -620 370 -560 {}
N 750 -710 750 -620 {}
N 370 -620 750 -620 {}
N 750 -1050 750 -1000 {}
N 750 -940 750 -880 {}
N 750 -820 750 -770 {}
N 310 -1290 330 -1290 {}
N 310 -1290 310 -1200 {}
N 310 -1200 310 -1110 {}
N 310 -1110 330 -1110 {}
N 250 -1200 310 -1200 {}
N 370 -1290 490 -1290 {}
N 490 -1350 490 -1290 {}
N 370 -1350 490 -1350 {}
N 370 -1350 370 -1320 {}
N 370 -1110 490 -1110 {}
N 490 -1110 490 -1050 {}
N 370 -1050 490 -1050 {}
N 370 -1080 370 -1050 {}
N 310 -710 330 -710 {}
N 310 -710 310 -620 {}
N 310 -620 310 -530 {}
N 310 -530 330 -530 {}
N 250 -620 310 -620 {}
N 370 -710 490 -710 {}
N 490 -770 490 -710 {}
N 370 -770 490 -770 {}
N 370 -770 370 -740 {}
N 370 -530 490 -530 {}
N 490 -530 490 -470 {}
N 370 -470 490 -470 {}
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
N 830 -970 830 -850 {}
N 830 -850 830 -350 {}
N 1230 -1470 1230 -1320 {}
N 1170 -1310 1190 -1310 {}
N 1450 -1470 1450 -1100 {}
N 1390 -1070 1410 -1070 {}
N 1390 -1470 1390 -1070 {}
N 1450 -1070 1570 -1070 {}
N 1570 -1470 1570 -1070 {}
N 1690 -1470 1690 -1100 {}
N 1450 -720 1450 -350 {}
N 1390 -750 1410 -750 {}
N 1390 -750 1390 -350 {}
N 1450 -750 1570 -750 {}
N 1570 -750 1570 -350 {}
N 1690 -720 1690 -350 {}
N 1630 -750 1650 -750 {}
N 1630 -750 1630 -350 {}
N 1690 -750 1810 -750 {}
N 1810 -750 1810 -350 {}
N 1930 -720 1930 -350 {}
N 1870 -750 1890 -750 {}
N 1870 -750 1870 -350 {}
N 1930 -750 2050 -750 {}
N 2050 -750 2050 -350 {}
N 2170 -720 2170 -350 {}
N 2310 -1470 2310 -940 {}
N 2310 -880 2310 -350 {}
N 2310 -910 2410 -910 {}
N 2410 -910 2410 -350 {}
N 170 -1470 370 -1470 {}
N 370 -1470 1230 -1470 {}
N 1230 -1470 1390 -1470 {}
N 1390 -1470 1450 -1470 {}
N 1450 -1470 1570 -1470 {}
N 1570 -1470 1690 -1470 {}
N 1690 -1470 2310 -1470 {}
N 170 -350 370 -350 {}
N 370 -350 830 -350 {}
N 830 -350 1390 -350 {}
N 1390 -350 1450 -350 {}
N 1450 -350 1570 -350 {}
N 1570 -350 1630 -350 {}
N 1630 -350 1690 -350 {}
N 1690 -350 1810 -350 {}
N 1810 -350 1870 -350 {}
N 1870 -350 1930 -350 {}
N 1930 -350 2050 -350 {}
N 2050 -350 2170 -350 {}
N 2170 -350 2310 -350 {}
N 2310 -350 2410 -350 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_01v8.sym} 350 -1110 0 0 {name=M1
W=0.42
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 370 -1030 3 0 {name=l0_S sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1170 -1310 0 0 {name=l0_B sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_01v8.sym} 350 -1290 0 0 {name=M2
W=0.42
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 370 -790 1 0 {name=l1_S sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 350 -530 0 0 {name=M3
W=0.42
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 350 -710 0 0 {name=M4
W=0.42
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 1430 -750 0 0 {name=M5
W=0.42
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8_lvt
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8_hvt.sym} 1430 -1070 0 0 {name=M6
W=0.42
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8_hvt
spiceprefix=X
}
C {sky130_fd_pr/nfet_03v3_nvt.sym} 1670 -750 0 0 {name=M7
W=0.42
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_03v3_nvt
spiceprefix=X
}
C {sky130_fd_pr/diode.sym} 2170 -750 0 0 {name=D1
model=diode_pw2nd_05v5
area=2.025e+11
perim=1.8e+06
spiceprefix=X
}
C {sky130_fd_pr/diode.sym} 1690 -1070 0 0 {name=D2
model=diode_pd2nw_05v5
area=2.025e+11
perim=1.8e+06
spiceprefix=X
}
C {sky130_fd_pr/res_generic_po.sym} 750 -740 2 1 {name=R1
W=0.33
L=1.65
model=res_generic_po
spiceprefix=X
mult=1
}
C {sky130_fd_pr/res_high_po_0p35.sym} 750 -850 2 0 {name=R2
L=0.62
model=res_high_po_0p35
spiceprefix=X
mult=1
}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 750 -970 2 0 {name=R3
L=0.62
model=res_xhigh_po_0p35
spiceprefix=X
mult=1
}
C {sky130_fd_pr/cap_mim_m3_1.sym} 750 -1080 2 1 {name=C1
model=cap_mim_m3_1
W=2
L=2
MF=1
spiceprefix=X
}
C {sky130_fd_pr/cap_var_lvt.sym} 1230 -1290 2 1 {name=C2
model=cap_var_lvt
W=1
L=0.18
VM=1
spiceprefix=X
}
C {sky130_fd_pr/npn_05v5.sym} 2290 -910 0 0 {name=Q1
model=npn_05v5_W1p00L1p00
m=1
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 1910 -750 0 0 {name=M8
W=0.42
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {iopin.sym} 170 -1470 2 0 {name=p1 lab=VDD}
C {iopin.sym} 170 -350 2 0 {name=p2 lab=VSS}
C {iopin.sym} 190 -910 2 0 {name=p3 lab=G}
