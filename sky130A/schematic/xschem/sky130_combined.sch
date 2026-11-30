v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Combined Test Cell} 1250 -1690 0 0 1 1 {hcenter=true}
N 340 -1260 340 -1200 {}
N 340 -1200 340 -1140 {}
N 340 -1200 720 -1200 {}
N 720 -1200 720 -1110 {}
N 720 -1200 1200 -1200 {}
N 1200 -1260 1200 -1200 {}
N 1420 -1040 1420 -910 {}
N 1660 -1040 1660 -910 {}
N 1420 -910 1420 -780 {}
N 1660 -910 1660 -780 {}
N 1900 -910 1900 -780 {}
N 2140 -910 2140 -780 {}
N 1420 -910 1660 -910 {}
N 1660 -910 1900 -910 {}
N 1900 -910 2140 -910 {}
N 2140 -910 2240 -910 {}
N 340 -680 340 -620 {}
N 340 -620 340 -560 {}
N 720 -710 720 -620 {}
N 340 -620 720 -620 {}
N 720 -1050 720 -1000 {}
N 720 -940 720 -880 {}
N 720 -820 720 -770 {}
N 280 -1290 300 -1290 {}
N 280 -1290 280 -1200 {}
N 280 -1200 280 -1110 {}
N 280 -1110 300 -1110 {}
N 220 -1200 280 -1200 {}
N 340 -1290 460 -1290 {}
N 460 -1350 460 -1290 {}
N 340 -1350 460 -1350 {}
N 340 -1350 340 -1320 {}
N 340 -1110 460 -1110 {}
N 460 -1110 460 -1050 {}
N 340 -1050 460 -1050 {}
N 340 -1080 340 -1050 {}
N 280 -710 300 -710 {}
N 280 -710 280 -620 {}
N 280 -620 280 -530 {}
N 280 -530 300 -530 {}
N 220 -620 280 -620 {}
N 340 -710 460 -710 {}
N 460 -770 460 -710 {}
N 340 -770 460 -770 {}
N 340 -770 340 -740 {}
N 340 -530 460 -530 {}
N 460 -530 460 -470 {}
N 340 -470 460 -470 {}
N 340 -500 340 -470 {}
N 340 -1470 340 -1350 {}
N 340 -470 340 -350 {}
N 340 -1050 340 -1030 {}
N 340 -790 340 -770 {}
N 220 -1200 220 -910 {}
N 220 -910 220 -620 {}
N 160 -910 220 -910 {}
N 740 -970 800 -970 {}
N 740 -850 800 -850 {}
N 800 -970 800 -850 {}
N 800 -850 800 -350 {}
N 1200 -1470 1200 -1320 {}
N 1140 -1310 1160 -1310 {}
N 1420 -1470 1420 -1100 {}
N 1360 -1070 1380 -1070 {}
N 1360 -1470 1360 -1070 {}
N 1420 -1070 1540 -1070 {}
N 1540 -1470 1540 -1070 {}
N 1660 -1470 1660 -1100 {}
N 1420 -720 1420 -350 {}
N 1360 -750 1380 -750 {}
N 1360 -750 1360 -350 {}
N 1420 -750 1540 -750 {}
N 1540 -750 1540 -350 {}
N 1660 -720 1660 -350 {}
N 1600 -750 1620 -750 {}
N 1600 -750 1600 -350 {}
N 1660 -750 1780 -750 {}
N 1780 -750 1780 -350 {}
N 1900 -720 1900 -350 {}
N 1840 -750 1860 -750 {}
N 1840 -750 1840 -350 {}
N 1900 -750 2020 -750 {}
N 2020 -750 2020 -350 {}
N 2140 -720 2140 -350 {}
N 2280 -1470 2280 -940 {}
N 2280 -880 2280 -350 {}
N 2280 -910 2440 -910 {}
N 2440 -910 2440 -350 {}
N 140 -1470 340 -1470 {}
N 340 -1470 1200 -1470 {}
N 1200 -1470 1360 -1470 {}
N 1360 -1470 1420 -1470 {}
N 1420 -1470 1540 -1470 {}
N 1540 -1470 1660 -1470 {}
N 1660 -1470 2280 -1470 {}
N 140 -350 340 -350 {}
N 340 -350 800 -350 {}
N 800 -350 1360 -350 {}
N 1360 -350 1420 -350 {}
N 1420 -350 1540 -350 {}
N 1540 -350 1600 -350 {}
N 1600 -350 1660 -350 {}
N 1660 -350 1780 -350 {}
N 1780 -350 1840 -350 {}
N 1840 -350 1900 -350 {}
N 1900 -350 2020 -350 {}
N 2020 -350 2140 -350 {}
N 2140 -350 2280 -350 {}
N 2280 -350 2440 -350 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_01v8.sym} 320 -1110 0 0 {name=M1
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
C {devices/lab_pin.sym} 340 -1030 0 0 {name=l0_S sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1140 -1310 0 0 {name=l0_B sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_01v8.sym} 320 -1290 0 0 {name=M2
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
C {devices/lab_pin.sym} 340 -790 0 0 {name=l1_S sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 320 -530 0 0 {name=M3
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 320 -710 0 0 {name=M4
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
C {sky130_fd_pr/nfet_01v8_lvt.sym} 1400 -750 0 0 {name=M5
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
C {sky130_fd_pr/pfet_01v8_hvt.sym} 1400 -1070 0 0 {name=M6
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
C {sky130_fd_pr/nfet_03v3_nvt.sym} 1640 -750 0 0 {name=M7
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
C {sky130_fd_pr/diode.sym} 2140 -750 0 0 {name=D1
model=diode_pw2nd_05v5
area=2.025e+11
perim=1.8e+06
spiceprefix=X
}
C {sky130_fd_pr/diode.sym} 1660 -1070 0 0 {name=D2
model=diode_pd2nw_05v5
area=2.025e+11
perim=1.8e+06
spiceprefix=X
}
C {sky130_fd_pr/res_generic_po.sym} 720 -740 2 0 {name=R1
W=0.33
L=1.65
model=res_generic_po
spiceprefix=X
mult=1
}
C {sky130_fd_pr/res_high_po_0p35.sym} 720 -850 2 0 {name=R2
L=0.62
model=res_high_po_0p35
spiceprefix=X
mult=1
}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 720 -970 2 0 {name=R3
L=0.62
model=res_xhigh_po_0p35
spiceprefix=X
mult=1
}
C {sky130_fd_pr/cap_mim_m3_1.sym} 720 -1080 2 1 {name=C1
model=cap_mim_m3_1
W=2
L=2
MF=1
spiceprefix=X
}
C {sky130_fd_pr/cap_var_lvt.sym} 1200 -1290 2 1 {name=C2
model=cap_var_lvt
W=1
L=0.18
VM=1
spiceprefix=X
}
C {sky130_fd_pr/npn_05v5.sym} 2260 -910 0 0 {name=Q1
model=npn_05v5_W1p00L1p00
m=1
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 1880 -750 0 0 {name=M8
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
C {devices/iopin.sym} 140 -1470 2 0 {name=p1 lab=VDD}
C {devices/iopin.sym} 140 -350 2 0 {name=p2 lab=VSS}
C {devices/iopin.sym} 160 -910 2 0 {name=p3 lab=G}
