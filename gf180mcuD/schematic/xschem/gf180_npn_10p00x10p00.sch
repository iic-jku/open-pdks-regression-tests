v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {NPN npn_10p00x10p00} 1250 -1690 0 0 1 1 {hcenter=true}
N 1280 -960 1280 -940 {}
N 1220 -910 1240 -910 {}
N 1280 -880 1280 -860 {}
N 1280 -910 1300 -910 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/npn_10p00x10p00.sym} 1260 -910 0 0 {name=Q1
model=npn_10p00x10p00
spiceprefix=X
m=1
lvs_format="@name @pinlist @model"
}
C {iopin.sym} 1280 -960 3 0 {name=p1 lab=C}
C {iopin.sym} 1220 -910 2 0 {name=p2 lab=B}
C {iopin.sym} 1280 -860 1 0 {name=p3 lab=E}
C {iopin.sym} 1300 -910 0 0 {name=p4 lab=S}
