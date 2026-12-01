v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Res. ppolyf_u_1k_6p0} 1250 -1690 0 0 1 1 {hcenter=true}
N 1290 -880 1290 -860 {}
N 1290 -960 1290 -940 {}
N 1250 -910 1270 -910 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/ppolyf_u_1k_6p0.sym} 1290 -910 0 0 {name=R1
W=1u
L=1u
model=ppolyf_u_1k_6p0
spiceprefix=X
m=1
lvs_format="@name @pinlist @model W=@W L=@L"
}
C {devices/iopin.sym} 1290 -960 3 0 {name=p1 lab=R0}
C {devices/iopin.sym} 1290 -860 1 0 {name=p2 lab=R1}
C {devices/iopin.sym} 1250 -910 2 0 {name=p3 lab=B}
