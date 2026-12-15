v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Pair of Isolated LV NMOS Stages (isolbox) as a Subcell} 1250 -1690 0 0 1 1 {hcenter=true}
N 1360 -970 1380 -970 {}
N 1360 -890 1380 -890 {}
N 1100 -910 1120 -910 {}
N 1360 -930 1380 -930 {}
N 1360 -850 1380 -850 {}
N 1240 -1030 1240 -1010 {}
N 1240 -810 1240 -790 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Simon Dorrer" rev=1.0 lock=true}
C {devices/iopin.sym} 1380 -970 0 0 {name=p1 lab=OUT1}
C {devices/iopin.sym} 1380 -890 0 0 {name=p2 lab=OUT2}
C {devices/iopin.sym} 1100 -910 2 0 {name=p3 lab=G}
C {devices/iopin.sym} 1380 -930 0 0 {name=p4 lab=IN1}
C {devices/iopin.sym} 1380 -850 0 0 {name=p5 lab=IN2}
C {devices/iopin.sym} 1240 -1030 3 0 {name=p6 lab=VDD}
C {devices/iopin.sym} 1240 -790 1 0 {name=p7 lab=VSS}
C {sg13_dnwell_stack_pair.sym} 1140 -830 0 0 {name=x1}
