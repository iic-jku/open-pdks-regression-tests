v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Metal Res. tm11k and rm4 on a Balun (Broken on Purpose: S1 and CT Swapped)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1100 -980 1100 -940 {}
N 1100 -880 1100 -840 {}
N 1360 -1030 1360 -990 {}
N 1360 -930 1360 -890 {}
N 1360 -890 1420 -890 {}
N 1360 -830 1360 -790 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Simon Dorrer" rev=1.0 lock=true}
C {gf180mcu_fd_pr/rm3.sym} 1100 -910 0 0 {name=R1
W=4u
L=2u
model=tm11k
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/rm3.sym} 1360 -960 0 0 {name=R2
W=4u
L=2u
model=rm4
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/rm3.sym} 1360 -860 0 0 {name=R3
W=4u
L=2u
model=rm4
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {devices/iopin.sym} 1100 -980 3 0 {name=p1 lab=P1}
C {devices/iopin.sym} 1100 -840 1 0 {name=p2 lab=P2}
C {devices/iopin.sym} 1360 -1030 3 0 {name=p3 lab=S1}
C {devices/iopin.sym} 1360 -790 1 0 {name=p4 lab=S2}
C {devices/iopin.sym} 1420 -890 0 0 {name=p5 lab=CT}
