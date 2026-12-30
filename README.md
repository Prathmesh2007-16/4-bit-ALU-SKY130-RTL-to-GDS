# 4-Bit ALU — SKY130 RTL to GDSII

A 4-bit Arithmetic Logic Unit (ALU) designed using Verilog HDL and implemented through a complete RTL-to-GDSII physical design flow using the SKY130 HD standard-cell library.

## Project Overview

| Parameter | Details |
|---|---|
| Design | 4-Bit ALU |
| Design Type | Combinational |
| RTL Language | Verilog HDL |
| Technology | SKY130 HD |
| Synthesis | Yosys |
| Physical Design | OpenROAD |
| Layout Viewer | KLayout |
| Verification | Netgen LVS, Magic, KLayout |

## Design Interface

| Signal | Width | Description |
|---|---:|---|
| A | 4-bit | First input |
| B | 4-bit | Second input |
| ALU_SEL | 3-bit | Operation selection |
| RESULT | 4-bit | ALU output |
| CARRY | 1-bit | Carry output |
| VPWR | 1-bit | Power |
| VGND | 1-bit | Ground |

## RTL-to-GDSII Flow

1. RTL Design using Verilog.
2. Functional Simulation using Icarus Verilog.
3. Logic Synthesis using Yosys.
4. Floorplanning.
5. Standard-cell Placement.
6. Detailed Routing.
7. Physical Verification.
8. Final GDSII Generation.

Clock Tree Synthesis was skipped because this is a combinational design without a clock network.

## Physical Design Results

### Area

| Metric | Result |
|---|---:|
| Synthesized Cells | 67 |
| Final Placed Instances | 64 |
| Cell Area | 590.5664 µm² |
| Die Area | 10,000 µm² |
| Core Area | 6,277.27 µm² |
| Core Utilization | 9.41% |

### Timing

| Metric | Result |
|---|---:|
| Setup Slack | +4.5007 ns |
| Setup TNS | 0 |
| Hold TNS | 0 |
| Setup Violations | 0 |
| Hold Violations | 0 |

Timing results are based on the generated SDC constraints. They should not be interpreted as a measured operating frequency.

### Power Estimation

| Component | Power |
|---|---:|
| Internal | 26.24 µW |
| Switching | 43.39 µW |
| Leakage | 0.00088 µW |
| Total | 69.64 µW |

Power is an activity-based estimate using simulation VCD data.

## Physical Verification

| Check | Result |
|---|---|
| DRC | Passed |
| LVS | Passed |
| Antenna Check | Passed |

LVS confirmed that the layout and netlist match. DRC reports showed zero violations in the reported checks.

## Layout Results

### Final GDS Layout

![Final GDS Layout](physical_design/images/gds.png)

### Detailed Routing

![Detailed Routing](physical_design/images/detailed%20routing.png)

## Repository Structure

```text
ALU_4bit/
├── config/
├── rtl/
├── tb/
├── synthesis/
├── physical_design/
│   ├── gds/
│   └── images/
├── docs/
│   └── final_outputs/
├── .gitignore
└── README.md
