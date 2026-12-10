* Ex 01 - CMOS Inverter, transient + VTC (ngspice / HSPICE-style netlist)
.include models.inc
.param VDD=1.8 Wn=0.9u Wp=2.7u L=0.18u
Vdd vdd 0 DC {VDD}
Vin in 0 PULSE(0 {VDD} 2n 0.1n 0.1n 4.9n 10n)
Mp out in vdd vdd PMOS180 W={Wp} L={L}
Mn out in 0   0   NMOS180 W={Wn} L={L}
Cl out 0 20f
.control
 set wr_singlescale
 tran 0.01n 30n
 meas tran tpHL trig v(in) val=0.9 rise=1 targ v(out) val=0.9 fall=1
 meas tran tpLH trig v(in) val=0.9 fall=1 targ v(out) val=0.9 rise=1
 meas tran trise trig v(out) val=0.18 rise=1 targ v(out) val=1.62 rise=1
 meas tran tfall trig v(out) val=1.62 fall=1 targ v(out) val=0.18 fall=1
 wrdata tran.dat v(in) v(out)
 dc Vin 0 1.8 0.01
 meas dc Vm when v(out)=v(in)
 wrdata vtc.dat v(out)
 quit
.endc
.end
