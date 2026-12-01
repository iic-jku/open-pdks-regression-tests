v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {PNP pnp_05p00x05p00} 1250 -1690 0 0 1 1 {hcenter=true}
N 1300 -880 1300 -860 {}
N 1240 -910 1260 -910 {}
N 1300 -960 1300 -940 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {gf180mcu_fd_pr/pnp_05p00x05p00.sym} 1280 -910 0 0 {name=Q1
model=pnp_05p00x05p00
spiceprefix=X
m=1
lvs_format="@name @pinlist @model"
}
C {devices/iopin.sym} 1300 -860 1 0 {name=p1 lab=C}
C {devices/iopin.sym} 1240 -910 2 0 {name=p2 lab=B}
C {devices/iopin.sym} 1300 -960 3 0 {name=p3 lab=E}
