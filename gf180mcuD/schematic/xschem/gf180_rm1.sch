v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Res. rm1} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -880 1260 -860 {}
N 1260 -960 1260 -940 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/rm1.sym} 1260 -910 0 0 {name=R1
W=0.23u
L=1u
model=rm1
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {devices/iopin.sym} 1260 -960 3 0 {name=p1 lab=R0}
C {devices/iopin.sym} 1260 -860 1 0 {name=p2 lab=R1}
