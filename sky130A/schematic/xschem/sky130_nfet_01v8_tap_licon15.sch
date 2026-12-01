v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {1.8 V NFET with Bulk Tie (Broken on Purpose: licon.15)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1250 -970 1250 -950 {}
N 1250 -890 1250 -860 {}
N 1250 -860 1250 -840 {}
N 1250 -920 1370 -920 {}
N 1370 -920 1370 -860 {}
N 1250 -860 1370 -860 {}
N 1190 -920 1210 -920 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {sky130_fd_pr/nfet_01v8.sym} 1230 -920 0 0 {name=M1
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
C {devices/iopin.sym} 1250 -970 3 0 {name=p1 lab=D}
C {devices/iopin.sym} 1250 -840 1 0 {name=p2 lab=S}
C {devices/iopin.sym} 1190 -920 2 0 {name=p3 lab=G}
