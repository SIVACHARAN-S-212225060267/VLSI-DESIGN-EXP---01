# Ex No: 01 - Design a CMOS Inverter and Analyze Transient Response using Synopsys EDA Tools

**Name:** Sivacharan S  |  **Register No.:** 212225060267  |  **Course:** 19EC410 - VLSI Design

## Aim
To design and simulate a CMOS inverter circuit using Synopsys EDA tools, analyze its electrical characteristics, and study its transient response.

## Tools Required

### Synopsys EDA Suite
- Synopsys Custom Compiler – For CMOS schematic design.
- Synopsys PrimeWave Design Environment – For simulation setup and waveform analysis.
- Synopsys PrimeSim HSPICE / PrimeSim – For circuit simulation and analysis.

### Process Design Kit (PDK)
- CMOS technology library (e.g., 180nm, 45nm node)

### Computer System
- Minimum **4GB RAM** and a **multi-core processor**
- Linux-based operating system compatible with the installed Synopsys tools.

## Procedure
### 1. Launch Synopsys Custom Compiler Environment
1. Open Synopsys Custom Compiler and set up the working library.
2. Create a new design library and associate it with the appropriate CMOS technology PDK.
3. Create a new schematic cell view for the CMOS inverter design.

### 2. Schematic Design
1. Select the NMOS and PMOS transistors from the technology library.
2. Connect the source terminal of the NMOS transistor to GND and its drain terminal to the output node.
3. Connect the source terminal of the PMOS transistor to VDD and its drain terminal to the same output node as the NMOS transistor.
4. Connect the gate terminals of both transistors together to form the input node (VIN).
5. Connect the NMOS bulk terminal to GND and the PMOS bulk terminal to VDD.
6. Connect a DC voltage source (VDC) to provide the supply voltage (VDD).
7. Connect a pulse voltage source (VPULSE) to provide the input signal.

### 3. Simulation
1. Check the schematic for errors and verify the electrical connections.
2. Create a testbench for the CMOS design.
3. Launch Synopsys PrimeWave Design Environment.
4. Select the appropriate simulator, such as PrimeSim HSPICE.
5. Configure transient analysis to study the time-domain response.
6. Set the simulation parameters, including supply voltage, input pulse period, rise time, fall time, and simulation stop time.
7. Run the simulation and verify the simulation results.

### 4. Waveform Analysis
1. Observe the input and output voltage waveforms using the PrimeWave waveform viewer.
2. Verify the circuit operation by comparing the output with the expected truth table.

## Circuit Diagram
### 1. Transistor-level schematic
![Schematic](images/schematic.png)

### 2. Transient simulation setup
```spice
.option post
.tran 10p 40n
.dc vin 0 'supply' 0.01
.probe v(in) v(out)
```

## Truth Table
| VIN | VOUT |
|:---:|:---:|
| 0 | 1 |
| 1 | 0 |

## HSPICE Netlist (equivalent of the schematic)
Also available as [`netlist/cmos_inverter.sp`](netlist/cmos_inverter.sp). The generic level-1 models let it run standalone; in the lab, replace them with the PDK `.lib` include.

```spice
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
```

## Output
### 1. Transient Analysis Output
![Simulated waveform](images/waveform.png)

*Simulated waveform of this circuit. It was produced by an ngspice cross-check run (netlist, models and full log in [`crosscheck/`](crosscheck/)); the cross-check uses its own device sizes, so absolute delays differ slightly from the HSPICE netlist above, while the logic behaviour is identical.*

<details><summary>Simulation log (functional check)</summary>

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
</details>

## Repository Structure
```
.
├── README.md
├── netlist/        HSPICE netlist for the Synopsys flow (cmos_inverter.sp)
├── images/         schematic and waveform images
└── crosscheck/     ngspice cross-check: netlist, models and simulation log
```

## Results
1. Successfully designed the CMOS inverter schematic using Synopsys EDA tools.
2. The simulation results demonstrated the correct logic operation of the inverter: the output switches between high (VDD) and low (0 V), opposite to the input voltage transitions.
