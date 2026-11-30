v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Res. rppd} 1250 -1690 0 0 1 1 {hcenter=true}
N 1260 -960 1260 -940 {}
N 1260 -880 1260 -860 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {devices/iopin.sym} 1260 -960 3 0 {name=p1 lab=R0}
C {devices/iopin.sym} 1260 -860 1 0 {name=p2 lab=R1}
C {sg13g2_pr/rppd.sym} 1260 -910 0 0 {name=R1
w=0.5e-6
l=0.5e-6
model=rppd
body=sub!
spiceprefix=X
b=0
m=1
value="expr_eng(  ( 70.0e-6 / @w + 260.0 * ( (@b + 1)* @l + ( 1.081*( @w + 6.0e-9 ) + 0.18e-6 )*@b ) / ( @w + 6.0e-9 ) ) / @m  )"
}
