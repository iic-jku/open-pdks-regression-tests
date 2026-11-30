v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Combined Test Cell} 1250 -1690 0 0 1 1 {hcenter=true}
N 990 -1060 990 -1030 {}
N 990 -1060 1170 -1060 {}
N 990 -1090 990 -1060 {}
N 1170 -1060 1170 -1050 {}
N 1170 -1080 1170 -1060 {}
N 1360 -960 1360 -950 {}
N 1460 -960 1460 -950 {}
N 1360 -950 1460 -950 {}
N 1360 -950 1360 -940 {}
N 1460 -950 1460 -940 {}
N 1460 -950 1640 -950 {}
N 1640 -960 1640 -950 {}
N 1640 -950 1640 -940 {}
N 990 -740 990 -720 {}
N 990 -740 1170 -740 {}
N 990 -760 990 -740 {}
N 1170 -760 1170 -740 {}
N 1170 -740 1170 -720 {}
N 1170 -990 1170 -980 {}
N 1170 -1150 1170 -1140 {}
N 1170 -1150 1240 -1150 {}
N 1240 -1150 1240 -990 {}
N 1170 -990 1240 -990 {}
N 1170 -920 1170 -900 {}
N 1170 -840 1170 -820 {}
N 930 -1000 950 -1000 {}
N 930 -1120 930 -1000 {}
N 930 -1120 950 -1120 {}
N 990 -1160 990 -1150 {}
N 990 -970 990 -960 {}
N 910 -1120 930 -1120 {}
N 990 -1120 1000 -1120 {}
N 1000 -1150 1000 -1120 {}
N 990 -1150 1000 -1150 {}
N 990 -970 1000 -970 {}
N 1410 -910 1420 -910 {}
N 1360 -880 1360 -860 {}
N 1410 -860 1460 -860 {}
N 1460 -880 1460 -860 {}
N 1410 -990 1420 -990 {}
N 1350 -910 1360 -910 {}
N 1350 -840 1350 -740 {}
N 1350 -840 1470 -840 {}
N 1350 -910 1350 -840 {}
N 1470 -910 1470 -840 {}
N 1460 -910 1470 -910 {}
N 1410 -860 1410 -740 {}
N 1360 -860 1410 -860 {}
N 1350 -740 1410 -740 {}
N 1350 -990 1360 -990 {}
N 1350 -1160 1350 -1060 {}
N 1350 -1160 1410 -1160 {}
N 1360 -1040 1360 -1020 {}
N 1410 -1040 1460 -1040 {}
N 1460 -1040 1460 -1020 {}
N 1410 -1160 1410 -1040 {}
N 1360 -1040 1410 -1040 {}
N 1350 -1060 1470 -1060 {}
N 1350 -1060 1350 -990 {}
N 1470 -1060 1470 -990 {}
N 1460 -990 1470 -990 {}
N 1350 -740 1350 -730 {}
N 1350 -1170 1350 -1160 {}
N 930 -790 950 -790 {}
N 930 -790 930 -690 {}
N 930 -690 950 -690 {}
N 990 -790 1000 -790 {}
N 1000 -830 1000 -790 {}
N 990 -830 1000 -830 {}
N 990 -830 990 -820 {}
N 990 -840 990 -830 {}
N 990 -650 990 -640 {}
N 990 -650 1000 -650 {}
N 990 -660 990 -650 {}
N 930 -1000 930 -790 {}
N 1640 -880 1640 -840 {}
N 1410 -910 1410 -860 {}
N 1400 -910 1410 -910 {}
N 1410 -1040 1410 -990 {}
N 1400 -990 1410 -990 {}
N 1470 -840 1640 -840 {}
N 1470 -1060 1640 -1060 {}
N 1640 -1060 1640 -1020 {}
N 1180 -680 1180 -650 {}
N 1170 -650 1170 -640 {}
N 1000 -1000 1000 -970 {}
N 990 -1000 1000 -1000 {}
N 1000 -690 1000 -650 {}
N 990 -690 1000 -690 {}
N 1170 -650 1180 -650 {}
N 1170 -660 1170 -650 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sg13g2_pr/cap_cmim.sym} 1170 -1020 2 0 {name=C1
model=cap_cmim
w=20.0e-6
l=20.0e-6
m=1
spiceprefix=X}
C {sg13g2_pr/sg13_lv_rf_nmos.sym} 970 -1000 0 0 {name=M1
l=0.72u
w=1.0u
ng=1
m=1
rfmode=1
model=sg13_lv_nmos
lvs_model=rfnmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_rf_pmos.sym} 970 -1120 0 0 {name=M2
l=0.72u
w=1.0u
ng=1
m=1
rfmode=1
model=sg13_lv_pmos
lvs_model=rfpmos
spiceprefix=X
}
C {iopin.sym} 990 -1160 3 0 {name=p2 lab=VDD}
C {iopin.sym} 990 -960 1 0 {name=p3 lab=VSS}
C {iopin.sym} 910 -1120 2 0 {name=p4 lab=G}
C {sg13g2_pr/dantenna.sym} 1640 -910 0 0 {name=D1
model=dantenna
l=0.78u
w=0.78u
spiceprefix=X
}
C {sg13g2_pr/dpantenna.sym} 1640 -990 0 0 {name=D2
model=dpantenna
l=0.78u
w=0.78u
spiceprefix=X
}
C {sg13g2_pr/schottky_nbl1.sym} 1170 -690 0 0 {name=D3
model=schottky_nbl1
Nx=1
Ny=1
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 1440 -910 0 0 {name=M3
l=0.45u
w=0.15u
ng=1
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 1440 -990 0 0 {name=M4
l=0.45u
w=0.15u
ng=1
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_hv_pmos.sym} 1380 -990 0 1 {name=M5
l=0.45u
w=0.3u
ng=1
m=1
model=sg13_hv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_hv_nmos.sym} 1380 -910 0 1 {name=M6
l=0.45u
w=0.3u
ng=1
m=1
model=sg13_hv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_hv_rf_nmos.sym} 970 -690 0 0 {name=M7
l=0.72u
w=1.0u
ng=1
m=1
rfmode=1
model=sg13_hv_nmos
lvs_model=rfnmoshv
spiceprefix=X
}
C {sg13g2_pr/sg13_hv_rf_pmos.sym} 970 -790 0 0 {name=M8
l=0.72u
w=1.0u
ng=1
m=1
rfmode=1
model=sg13_hv_pmos
lvs_model=rfpmoshv
spiceprefix=X
}
C {sg13g2_pr/rsil.sym} 1170 -790 0 0 {name=R1
w=0.5e-6
l=0.5e-6
model=rsil
body="tcleval([expr \\\{$lvs_ignore ? \\\{VSS\\\} : \\\{psub\\\}\\\}])"
spiceprefix=X
m=1
value="expr_eng(  ( 9.0e-6 / @w + 7.0 * ( @l ) / ( @w + 1.0e-8 ) ) / @m  )"
}
C {sg13g2_pr/rppd.sym} 1170 -870 0 0 {name=R2
w=0.5e-6
l=0.5e-6
model=rppd
body="tcleval([expr \\\{$lvs_ignore ? \\\{VSS\\\} : \\\{psub\\\}\\\}])"
spiceprefix=X
b=0
m=1
value="expr_eng(  ( 70.0e-6 / @w + 260.0 * ( (@b + 1)* @l + ( 1.081*( @w + 6.0e-9 ) + 0.18e-6 )*@b ) / ( @w + 6.0e-9 ) ) / @m  )"
}
C {sg13g2_pr/rhigh.sym} 1170 -950 0 0 {name=R3
w=0.5e-6
l=0.96e-6
model=rhigh
body="tcleval([expr \\\{$lvs_ignore ? \\\{VSS\\\} : \\\{psub\\\}\\\}])"
spiceprefix=X
b=0
m=1
value="expr_eng(  ( 1.6e-4 / @w + 1360.0 * ( (@b + 1)* @l + ( 1.081*( @w - 0.04e-6 ) + 0.18e-6 )*@b ) / ( @w - 0.04e-6 ) ) / @m  )"
}
C {lab_pin.sym} 990 -840 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 990 -640 3 0 {name=p7 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1350 -1170 1 0 {name=p6 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1350 -730 3 0 {name=p5 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1170 -640 3 0 {name=p11 sig_type=std_logic lab=VSS
}
C {sg13g2_pr/cap_rfcmim.sym} 1170 -1110 0 0 {name=C2 
model=cap_rfcmim
lvs_model=rfcmim
w=10.0e-6
l=10.0e-6
wfeed=5.0e-6
spiceprefix=X}
C {lab_pin.sym} 1140 -1110 0 0 {name=p8 sig_type=std_logic lab=VSS
}
