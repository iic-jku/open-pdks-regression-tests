v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Cap. MIM cap_mim_2f0fF (Broken on Purpose: MIMTM.10)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -960 1260 -940 {}
N 1260 -880 1260 -860 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} 1260 -910 0 0 {name=C1
W=5u
L=5u
model=cap_mim_2f0fF
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {devices/iopin.sym} 1260 -960 3 0 {name=p1 lab=C0}
C {devices/iopin.sym} 1260 -860 1 0 {name=p2 lab=C1}
