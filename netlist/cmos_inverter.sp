* Ex 01 - CMOS Inverter : transient + DC transfer characteristic
.option post
.param supply=1.8
* generic 180 nm level-1 models (replace with the PDK .lib include in the lab)
.model nmos1 nmos level=1 vto=0.45  kp=170u lambda=0.05 gamma=0.4 phi=0.8
.model pmos1 pmos level=1 vto=-0.45 kp=60u  lambda=0.05 gamma=0.4 phi=0.8

vdd vdd 0 'supply'
vin in  0 pulse(0 'supply' 0 100p 100p 5n 10n)

*  drain gate source bulk
mp out in vdd vdd pmos1 w=2u l=0.18u
mn out in 0   0   nmos1 w=1u l=0.18u
cl out 0 10f

.tran 10p 40n
.dc vin 0 'supply' 0.01
.probe v(in) v(out)
.end
