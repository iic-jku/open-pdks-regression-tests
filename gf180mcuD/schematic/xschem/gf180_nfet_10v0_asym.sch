v {xschem version=3.4.8RC file_version=1.3
* Copyright 2022 GlobalFoundries PDK Authors
*
* Licensed under the Apache License, Version 2.0 (the "License");
* you may not use this file except in compliance with the License.
* You may obtain a copy of the License at
*
*     https://www.apache.org/licenses/LICENSE-2.0
*
* Unless required by applicable law or agreed to in writing, software
* distributed under the License is distributed on an "AS IS" BASIS,
* WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
* See the License for the specific language governing permissions and
* limitations under the License.

}
G {}
K {}
V {}
S {}
F {}
E {}
T {10 V Asymmetric NFET (LDMOS, no Layout)} 1250 -1690 0 0 1 1 {hcenter=true}
N 1240 -960 1240 -940 {}
N 1240 -880 1240 -860 {}
N 1180 -910 1200 -910 {}
N 1240 -910 1340 -910 {}
C {title-3.sym} 0 0 0 0 {name=l1 author="Julian Schwarz" rev=1.0 lock=true}
C {devices/iopin.sym} 1180 -910 2 0 {name=p2 lab=G}
C {devices/iopin.sym} 1240 -860 1 0 {name=p3 lab=D}
C {devices/iopin.sym} 1240 -960 3 0 {name=p4 lab=S}
C {devices/iopin.sym} 1340 -910 0 0 {name=p1 lab=B}
C {gf180mcu_fd_pr/nfet_10v0_asym.sym} 1220 -910 0 0 {name=M2
L=0.60u
W=25u
nf=1
m=1
ad="'W * 1.48u'"
pd="'2 * (W + 1.48u)'"
as="'W * 0.48u'"
ps="'2 * (W + 0.48u)'"
nrd=0 nrs=0
sa=0 sb=0 sd=0
model=nfet_10v0_asym
spiceprefix=X
}
