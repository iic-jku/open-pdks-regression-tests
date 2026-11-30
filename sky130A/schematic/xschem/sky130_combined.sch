v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Combined Test Cell} 1250 -1690 0 0 1 1 {hcenter=true}
N 810 -1190 830 -1190 {}
N 750 -1160 770 -1160 {}
N 810 -1130 830 -1130 {}
N 810 -1160 830 -1160 {}
N 1050 -1130 1070 -1130 {}
N 990 -1160 1010 -1160 {}
N 1050 -1190 1070 -1190 {}
N 1050 -1160 1070 -1160 {}
N 1290 -1190 1310 -1190 {}
N 1230 -1160 1250 -1160 {}
N 1290 -1130 1310 -1130 {}
N 1290 -1160 1310 -1160 {}
N 1530 -1130 1550 -1130 {}
N 1470 -1160 1490 -1160 {}
N 1530 -1190 1550 -1190 {}
N 1530 -1160 1550 -1160 {}
N 1770 -1190 1790 -1190 {}
N 1710 -1160 1730 -1160 {}
N 1770 -1130 1790 -1130 {}
N 1770 -1160 1790 -1160 {}
N 2010 -1130 2030 -1130 {}
N 1950 -1160 1970 -1160 {}
N 2010 -1190 2030 -1190 {}
N 2010 -1160 2030 -1160 {}
N 810 -950 830 -950 {}
N 750 -920 770 -920 {}
N 810 -890 830 -890 {}
N 810 -920 830 -920 {}
N 1030 -890 1030 -870 {}
N 1030 -970 1030 -950 {}
N 1270 -890 1270 -870 {}
N 1270 -970 1270 -950 {}
N 1510 -890 1510 -870 {}
N 1510 -970 1510 -950 {}
N 1750 -890 1750 -870 {}
N 1750 -970 1750 -950 {}
N 1710 -920 1730 -920 {}
N 1990 -890 1990 -870 {}
N 1990 -970 1990 -950 {}
N 1950 -920 1970 -920 {}
N 790 -730 790 -710 {}
N 790 -650 790 -630 {}
N 1030 -730 1030 -710 {}
N 1030 -650 1030 -630 {}
N 970 -660 990 -660 {}
N 1290 -710 1310 -710 {}
N 1230 -680 1250 -680 {}
N 1290 -650 1310 -650 {}
N 1290 -680 1310 -680 {}
N 1530 -710 1550 -710 {}
N 1470 -680 1490 -680 {}
N 1530 -650 1550 -650 {}
N 1530 -680 1550 -680 {}
N 550 -1160 590 -1160 {}
N 550 -1120 590 -1120 {}
N 550 -1080 590 -1080 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_01v8.sym} 790 -1160 0 0 {name=M1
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
C {lab_pin.sym} 830 -1190 0 0 {name=l0_D sig_type=std_logic lab=net1}
C {lab_pin.sym} 750 -1160 2 0 {name=l0_G sig_type=std_logic lab=G}
C {lab_pin.sym} 830 -1130 0 0 {name=l0_S sig_type=std_logic lab=VSS}
C {lab_pin.sym} 830 -1160 0 0 {name=l0_B sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_01v8.sym} 1030 -1160 0 0 {name=M2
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
C {lab_pin.sym} 1070 -1130 0 0 {name=l1_D sig_type=std_logic lab=net1}
C {lab_pin.sym} 990 -1160 2 0 {name=l1_G sig_type=std_logic lab=G}
C {lab_pin.sym} 1070 -1190 0 0 {name=l1_S sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1070 -1160 0 0 {name=l1_B sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1270 -1160 0 0 {name=M3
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
C {lab_pin.sym} 1310 -1190 0 0 {name=l2_D sig_type=std_logic lab=net3}
C {lab_pin.sym} 1230 -1160 2 0 {name=l2_G sig_type=std_logic lab=G}
C {lab_pin.sym} 1310 -1130 0 0 {name=l2_S sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1310 -1160 0 0 {name=l2_B sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1510 -1160 0 0 {name=M4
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
C {lab_pin.sym} 1550 -1130 0 0 {name=l3_D sig_type=std_logic lab=net3}
C {lab_pin.sym} 1470 -1160 2 0 {name=l3_G sig_type=std_logic lab=G}
C {lab_pin.sym} 1550 -1190 0 0 {name=l3_S sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1550 -1160 0 0 {name=l3_B sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 1750 -1160 0 0 {name=M5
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
C {lab_pin.sym} 1790 -1190 0 0 {name=l4_D sig_type=std_logic lab=net2}
C {lab_pin.sym} 1710 -1160 2 0 {name=l4_G sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1790 -1130 0 0 {name=l4_S sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1790 -1160 0 0 {name=l4_B sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_01v8_hvt.sym} 1990 -1160 0 0 {name=M6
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
C {lab_pin.sym} 2030 -1130 0 0 {name=l5_D sig_type=std_logic lab=net2}
C {lab_pin.sym} 1950 -1160 2 0 {name=l5_G sig_type=std_logic lab=VDD}
C {lab_pin.sym} 2030 -1190 0 0 {name=l5_S sig_type=std_logic lab=VDD}
C {lab_pin.sym} 2030 -1160 0 0 {name=l5_B sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_03v3_nvt.sym} 790 -920 0 0 {name=M7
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
C {lab_pin.sym} 830 -950 0 0 {name=l6_D sig_type=std_logic lab=net2}
C {lab_pin.sym} 750 -920 2 0 {name=l6_G sig_type=std_logic lab=VSS}
C {lab_pin.sym} 830 -890 0 0 {name=l6_S sig_type=std_logic lab=VSS}
C {lab_pin.sym} 830 -920 0 0 {name=l6_B sig_type=std_logic lab=VSS}
C {sky130_fd_pr/diode.sym} 1030 -920 0 0 {name=D1
model=diode_pw2nd_05v5
area=2.025e+11
perim=1.8e+06
spiceprefix=X
}
C {lab_pin.sym} 1030 -870 1 0 {name=l7_d0 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1030 -970 3 0 {name=l7_d1 sig_type=std_logic lab=net2}
C {sky130_fd_pr/diode.sym} 1270 -920 0 0 {name=D2
model=diode_pd2nw_05v5
area=2.025e+11
perim=1.8e+06
spiceprefix=X
}
C {lab_pin.sym} 1270 -870 1 0 {name=l8_d0 sig_type=std_logic lab=net2}
C {lab_pin.sym} 1270 -970 3 0 {name=l8_d1 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/res_generic_po.sym} 1510 -920 0 0 {name=R1
W=0.33
L=1.65
model=res_generic_po
spiceprefix=X
mult=1
}
C {lab_pin.sym} 1510 -870 1 0 {name=l9_M sig_type=std_logic lab=net6}
C {lab_pin.sym} 1510 -970 3 0 {name=l9_P sig_type=std_logic lab=net3}
C {sky130_fd_pr/res_high_po_0p35.sym} 1750 -920 0 0 {name=R2
L=0.62
model=res_high_po_0p35
spiceprefix=X
mult=1
}
C {lab_pin.sym} 1750 -870 1 0 {name=l10_M sig_type=std_logic lab=net5}
C {lab_pin.sym} 1750 -970 3 0 {name=l10_P sig_type=std_logic lab=net6}
C {lab_pin.sym} 1710 -920 2 0 {name=l10_B sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1990 -920 0 0 {name=R3
L=0.62
model=res_xhigh_po_0p35
spiceprefix=X
mult=1
}
C {lab_pin.sym} 1990 -870 1 0 {name=l11_M sig_type=std_logic lab=net4}
C {lab_pin.sym} 1990 -970 3 0 {name=l11_P sig_type=std_logic lab=net5}
C {lab_pin.sym} 1950 -920 2 0 {name=l11_B sig_type=std_logic lab=VSS}
C {sky130_fd_pr/cap_mim_m3_1.sym} 790 -680 0 0 {name=C1
model=cap_mim_m3_1
W=2
L=2
MF=1
spiceprefix=X
}
C {lab_pin.sym} 790 -730 3 0 {name=l12_c0 sig_type=std_logic lab=net4}
C {lab_pin.sym} 790 -630 1 0 {name=l12_c1 sig_type=std_logic lab=net1}
C {sky130_fd_pr/cap_var_lvt.sym} 1030 -680 0 0 {name=C2
model=cap_var_lvt
W=1
L=0.18
VM=1
spiceprefix=X
}
C {lab_pin.sym} 1030 -730 3 0 {name=l13_c0 sig_type=std_logic lab=net1}
C {lab_pin.sym} 1030 -630 1 0 {name=l13_c1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 970 -660 2 0 {name=l13_b sig_type=std_logic lab=VSS}
C {sky130_fd_pr/npn_05v5.sym} 1270 -680 0 0 {name=Q1
model=npn_05v5_W1p00L1p00
m=1
spiceprefix=X
}
C {lab_pin.sym} 1310 -710 0 0 {name=l14_c sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1230 -680 2 0 {name=l14_b sig_type=std_logic lab=net2}
C {lab_pin.sym} 1310 -650 0 0 {name=l14_e sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1310 -680 0 0 {name=l14_s sig_type=std_logic lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 1510 -680 0 0 {name=M8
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
C {lab_pin.sym} 1550 -710 0 0 {name=l15_D sig_type=std_logic lab=net2}
C {lab_pin.sym} 1470 -680 2 0 {name=l15_G sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1550 -650 0 0 {name=l15_S sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1550 -680 0 0 {name=l15_B sig_type=std_logic lab=VSS}
C {iopin.sym} 550 -1160 2 0 {name=p1 lab=VDD}
C {iopin.sym} 550 -1120 2 0 {name=p2 lab=VSS}
C {iopin.sym} 550 -1080 2 0 {name=p3 lab=G}
