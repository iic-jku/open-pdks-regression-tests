v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Metal Res. tm11k and rm4 on a Spiral Inductor (Broken on Purpose: No Res., LA Shorted to LB)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -1040 1260 -1000 {}
N 1260 -940 1260 -880 {}
N 1260 -820 1260 -780 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Simon Dorrer" rev=1.0 lock=true}
C {gf180mcu_fd_pr/rm3.sym} 1260 -970 0 0 {name=R1
W=4u
L=2u
model=tm11k
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {gf180mcu_fd_pr/rm3.sym} 1260 -850 0 0 {name=R2
W=4u
L=2u
model=rm4
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {devices/iopin.sym} 1260 -1040 3 0 {name=p1 lab=LA}
C {devices/iopin.sym} 1260 -780 1 0 {name=p2 lab=LB}
