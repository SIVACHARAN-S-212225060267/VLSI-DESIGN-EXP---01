# VLSI-DESIGN-EXP-01

# Ex No: 01 - Design a CMOS Inverter and Analyze its Transient Response using Synopsys EDA Tools

**Name:** Sivacharan S &nbsp;|&nbsp; **Reg. No:** 212225060267 &nbsp;|&nbsp; **Course:** VLSI Design Laboratory (B.E. ECE, Saveetha Engineering College)

## Aim
To design and simulate a CMOS inverter using Synopsys EDA tools, analyse its DC transfer characteristic and study its transient response (propagation delay, rise time and fall time).

## Tools Required

### Synopsys EDA Suite
- Synopsys Custom Compiler – CMOS schematic design.
- Synopsys PrimeWave Design Environment – simulation setup and waveform analysis.
- Synopsys PrimeSim HSPICE / PrimeSim – circuit simulation.

### Process Design Kit (PDK)
- CMOS technology library (e.g. 180 nm / 45 nm node).

### Computer System
- Minimum **4 GB RAM**, multi-core processor, Linux OS compatible with the Synopsys tools.

### Cross-check used for the results in this repository
- `ngspice-42` with the generic 180 nm Level-1 models in `models.inc` (VDD = 1.8 V). The netlist is plain SPICE, so it can be run unchanged in PrimeSim HSPICE after pointing `.include` to the PDK models.

## Circuit description
| Device | Type | Drain | Gate | Source | Bulk | W/L |
|---|---|---|---|---|---|---|
| Mp | PMOS | OUT | IN | VDD | VDD | 2.7 µm / 0.18 µm |
| Mn | NMOS | OUT | IN | GND | GND | 0.9 µm / 0.18 µm |

Supply VDD = 1.8 V (VDC), input = VPULSE 0 → 1.8 V (td 2 ns, tr = tf = 0.1 ns, width 4.9 ns, period 10 ns), load CL = 20 fF.

## Truth table
| IN | OUT |
|---|---|
| 0 | 1 |
| 1 | 0 |

## Procedure

### 1. Launch Synopsys Custom Compiler
1. Open Synopsys Custom Compiler and set up the working library.
2. Create a new design library and attach the CMOS technology PDK.
3. Create a new schematic cell view for the design.

### 2. Schematic design
1. Select one NMOS and one PMOS from the technology library.
2. Connect the NMOS source and bulk to GND; connect the PMOS source and bulk to VDD.
3. Join both gates to form the input node `IN`; join both drains to form the output node `OUT`.
4. Add VDC (VDD) and VPULSE (IN) sources and a load capacitor from `OUT` to GND.

### 3. Simulation
1. Check and save the schematic; verify the electrical connections.
2. Create a testbench (VDC supply + VPULSE sources, load capacitor on the output).
3. Launch PrimeWave Design Environment and select PrimeSim HSPICE.
4. Configure **transient analysis** (stop time, rise/fall time, pulse width and period as in the netlist).
5. Run the simulation and view the waveforms.

### 4. Command used for the cross-check
```
ngspice -b -o sim.log inverter.sp
```

## Files
| File | Description |
|---|---|
| `inverter.sp` | SPICE netlist / testbench of the circuit |
| `models.inc` | generic 180 nm MOS models |
| `simulation_output.txt` | simulation report (same as below) |

## Output (transient analysis)
```
Ex 01 - CMOS inverter
Simulator: ngspice-42 (generic 180 nm Level-1 models, VDD=1.8 V, CL=20 fF, Wn=0.9u Wp=2.7u L=0.18u)

Transient samples (input pulse 0->1.8 V, td=2 ns, width 4.9 ns, period 10 ns)
  t(ns) | Vin(V) | Vout(V) | Vin logic | Vout logic | expected | result
  ------------------------------------------------------------------
    1.0 |  0.000 |   1.800 |         0 |          1 |        1 | PASS
    3.0 |  1.800 |   0.000 |         1 |          0 |        0 | PASS
    5.0 |  1.800 |   0.000 |         1 |          0 |        0 | PASS
    6.5 |  1.800 |   0.000 |         1 |          0 |        0 | PASS
    8.0 |  0.000 |   1.800 |         0 |          1 |        1 | PASS
   11.0 |  0.000 |   1.800 |         0 |          1 |        1 | PASS
   13.0 |  1.800 |   0.000 |         1 |          0 |        0 | PASS
   16.0 |  1.800 |   0.000 |         1 |          0 |        0 | PASS
   18.0 |  0.000 |   1.800 |         0 |          1 |        1 | PASS
   21.0 |  0.000 |   1.800 |         0 |          1 |        1 | PASS
   23.0 |  1.800 |   0.000 |         1 |          0 |        0 | PASS
   26.0 |  1.800 |   0.000 |         1 |          0 |        0 | PASS
   28.0 |  0.000 |   1.800 |         0 |          1 |        1 | PASS

Functional check: 13/13 samples PASS

Timing (50 % points / 10-90 % edges)
  tpHL (propagation delay, high->low) = 52.2 ps
  tpLH (propagation delay, low->high) = 49.1 ps
  tp  (average)                       = 50.7 ps
  rise time (10-90 %)                 = 63.6 ps
  fall time (90-10 %)                 = 62.4 ps

DC transfer characteristic: switching threshold Vm (Vout = Vin) = 0.908 V
  Vin(V) : Vout(V)
   0.00  :  1.800
   0.40  :  1.800
   0.60  :  1.784
   0.80  :  1.670
   0.90  :  1.393
   1.00  :  0.154
   1.20  :  0.018
   1.40  :  0.000
   1.80  :  0.000
```

### Simulated waveform
![Simulated waveform](images/waveform.png)

*Generated from the simulation data in this repository (`simulation_output.txt`, ngspice).*

## Results
1. The CMOS inverter was designed with Synopsys EDA tools and verified by transient and DC analysis.
2. Output switches between VDD (1.8 V) and 0 V, inverting the input in all sampled states.
3. Measured: tpHL = 52.2 ps, tpLH = 49.1 ps, rise time = 63.6 ps, fall time = 62.4 ps, switching threshold Vm = 0.908 V (≈ VDD/2).
