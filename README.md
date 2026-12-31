# 8-bit ALU | RTL-to-GDSII ASIC Design
![ASIC Layout](docs/alu_layout.png)
## Overview

Design, exhaustive functional verification, physical
implementation and PPA optimization of an 8-bit
combinational ALU using SKY130 130nm technology.

## Features

- 16 arithmetic, logical, shift and rotate operations
- Carry, overflow, zero and negative status flags
- 1,048,576 exhaustive testbench input combinations
- RTL-to-GDSII implementation
- Multi-corner static timing analysis
- Post-global-routing design optimization

## Tools Used

- Verilog HDL
- Icarus Verilog
- Yosys
- OpenLane 2
- OpenROAD
- OpenSTA
- SKY130 PDK
- Magic
- Netgen
- KLayout

## ASIC Design Flow

RTL Design → Functional Verification → Synthesis →
Floorplanning → Placement → Routing →
Physical Verification → GDSII

## Final ASIC Layout

![ASIC Layout](docs/alu_layout.png)

## Implementation Results

| Parameter | Result |
|---|---:|
| Technology | SKY130 130nm |
| Standard Cells | 354 |
| Die Area | 8562.71 µm² |
| Cell Area | 2049.47 µm² |
| Core Utilization | 35.45% |
| Estimated Power | 62.996 µW |
| Worst Setup Slack | +5.141 ns |
| Worst Hold Slack | +8.181 ns |
| DRC Violations | 0 |
| LVS Errors | 0 |
| Slew Violations | 0 |
| Antenna Violations | 0 |

## PPA Optimization

Post-global-routing design repair eliminated all 22
reported slew violations.

| Parameter | Before | After |
|---|---:|---:|
| Slew Violations | 22 | 0 |
| Cell Count | 347 | 354 |
| Estimated Power (µW) | 62.676 | 62.996 |
| Cell Area (µm²) | 2029.45 | 2049.47 |
| Die Area (µm²) | 8562.71 | 8562.71 |

### Optimization Achievements

- 100% reduction in reported slew violations
- 0.51% estimated power overhead
- 0.99% standard cell area overhead
- No increase in die area
- Zero reported DRC and LVS errors

## Reproduce the Results

Run the functional simulation:

```bash
iverilog -g2012 -s tb_alu8 -o alu_sim design.sv tb_alu8.v
vvp alu_sim
```

Run the ASIC implementation in OpenLane 2:

```bash
openlane config.json
```

## Final Deliverables

- GDSII physical layout
- OpenLane configuration files
- RTL source code
- Exhaustive verification testbench
- Physical implementation metrics
- Layout visualization

## Limitations

Power and timing results are EDA estimates under
configured analysis conditions. The ALU is a
combinational design, and the virtual timing reference
does not represent a measured operating frequency.
No silicon fabrication has been performed.

## Author

Divjot Singh
Electrical and Electronics Engineering
UIET, Panjab University![ASIC Layout](./docs/alu_layout.png)