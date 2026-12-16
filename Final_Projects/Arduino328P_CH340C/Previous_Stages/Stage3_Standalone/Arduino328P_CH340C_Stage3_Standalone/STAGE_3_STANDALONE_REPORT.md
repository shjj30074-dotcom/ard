# Stage 3 Standalone — Current Build Report

## Authoritative status

The standalone generator was cleaned and rebuilt at 2026-12-16 04:35:49–04:36:05. The generated netlist proves the requested standalone circuitry and connector mappings. ERC has zero errors and 23 warnings, all intentional one-use external-interface global-label warnings. This standalone sheet is ready for a future integration review, but Stage 2 has not been integrated.

No Stage 2 file, backup, or PCB file was modified.

## Generator cleanup

- Each reference is created exactly once; the generator reports 14 components with no duplicate references.
- Y1, C1, and C2 each have one declaration.
- `label_pin()` uses one method only: a single global label directly on the verified pin endpoint; no label wire stub is generated.
- There are no obsolete crystal junctions or duplicate LED routes.
- Generator geometry check: 7 wires, 0 junctions, passed.

## Components and footprints

| Reference | Value | Footprint |
|---|---|---|
| C1, C2 | 22pF | Capacitor_SMD:C_0603_1608Metric |
| C3, C4, C5 | 100nF | Capacitor_SMD:C_0603_1608Metric |
| C6 | 10uF | Capacitor_SMD:C_0805_2012Metric |
| D1 | D13 LED | LED_SMD:LED_0603_1608Metric |
| J1 | AVR ISP 2x3 | Connector_PinHeader_2.54mm:PinHeader_2x03_P2.54mm_Vertical |
| J2 | DIGITAL D0-D7 | Connector_PinHeader_2.54mm:PinHeader_1x08_P2.54mm_Vertical |
| J3 | DIGITAL D8-D13 | Connector_PinHeader_2.54mm:PinHeader_1x06_P2.54mm_Vertical |
| J4 | ANALOG A0-A5 | Connector_PinHeader_2.54mm:PinHeader_1x06_P2.54mm_Vertical |
| J5 | +5V/GND | Connector_PinHeader_2.54mm:PinHeader_1x02_P2.54mm_Vertical |
| R1 | 1k | Resistor_SMD:R_0603_1608Metric |
| Y1 | 16MHz | Crystal:Crystal_SMD_3215-2Pin_3.2x1.5mm |

The exported BOM contains 14 unique physical references. Symbol pin counts equal footprint pad counts: J1 6/6, J2 8/8, J3 6/6, J4 6/6, J5 2/2. Y1 uses a verified two-pad crystal footprint.

## Connector pin-to-net mapping from current netlist

| Connector | Mapping |
|---|---|
| J1 ISP | 1=STG3_MISO; 2=+5V; 3=STG3_D13/SCK; 4=STG3_MOSI; 5=RESET; 6=GND |
| J2 | 1=STG3_D0; 2=STG3_D1; 3=STG3_D2; 4=STG3_D3; 5=STG3_D4; 6=STG3_D5; 7=STG3_D6; 8=STG3_D7 |
| J3 | 1=STG3_D8; 2=STG3_D9; 3=STG3_D10; 4=STG3_D11; 5=STG3_D12; 6=STG3_D13 |
| J4 | 1=STG3_A0; 2=STG3_A1; 3=STG3_A2; 4=STG3_A3; 5=STG3_A4; 6=STG3_A5 |
| J5 | 1=+5V; 2=GND |

## Netlist-based circuit proof

- Crystal XTAL1: `STG3_XTAL1` contains Y1 pin 1 and C1 pin 1 only.
- Crystal XTAL2: `STG3_XTAL2` contains Y1 pin 2 and C2 pin 1 only.
- XTAL1 and XTAL2 are distinct nets. C1 pin 2 and C2 pin 2 are both on GND.
- AREF: C3 pin 1 is on `STG3_AREF`; C3 pin 2 is on GND. It is not on +5V.
- Decoupling: C4, C5, and C6 pin 1 are on +5V; pin 2 of each is on GND. C4 and C5 are 100nF; C6 is 10uF.
- LED: `STG3_D13` contains J1 pin 3, J3 pin 6, and R1 pin 1. R1 pin 2 is on the separate LED-anode net with D1 pin 2. D1 pin 1 is on GND. This proves the resistor is not shorted.
- The schematic contains 31 global labels and no hierarchical labels. The required interface names are present in the exported netlist.

## ERC results from the current report

Command:

`kicad-cli sch erc Arduino328P_CH340C_Stage3_Standalone.kicad_sch --severity-all --exit-code-violations -o Arduino328P_CH340C_Stage3_Standalone_ERC.rpt`

Exit code: 5 because warnings are included in `--exit-code-violations`.

- Errors: 0
- Warnings: 23
- Total messages: 23
- Warning category: `isolated_pin_label` only.

The 23 warnings are one each for the intentionally external, currently unpaired interface labels: STG3_AREF, STG3_MISO, RESET, STG3_MOSI, STG3_D0–STG3_D13, and STG3_A0–STG3_A5. They are expected until a future parent/Stage 2 sheet is integrated. No ERC violations were suppressed.

## Fresh command results

Generation and export interval: 2026-12-16 04:35:49–04:36:05.

- Generator: exit 0
- Netlist export: exit 0
- BOM export: exit 0
- PDF export: exit 0
- ERC: exit 5, with 0 errors and 23 warnings

## Current output files

All paths are under `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage3_Standalone`.

| File | Timestamp | Size | SHA-256 |
|---|---|---:|---|
| `generate_stage3.py` | 2026-12-16 04:32:13 | 3715 | 91E4726C81D5F158EDE0ADB75398B0F0EA08176FD095289D56FF0AF991495314 |
| `Arduino328P_CH340C_Stage3_Standalone.kicad_sch` | 2026-12-16 04:35:50 | 68945 | 36255D3024164D0D6BE7CB9A16E50D0F299A671CE5515B2C30D0AD797F93A072 |
| `Arduino328P_CH340C_Stage3_Standalone.net` | 2026-12-16 04:35:50 | 30142 | 4C60652DCE8E670FF991209D8C84038FD3EE173BDF7FDDD306F1ED817F26AACC |
| `Arduino328P_CH340C_Stage3_Standalone_BOM.csv` | 2026-12-16 04:35:51 | 961 | 2C9BAF8BEB10BAF8AFC65BC9D324963E0C7032A4C20688493F9EAAC2B481CD5A |
| `Arduino328P_CH340C_Stage3_Standalone_ERC.rpt` | 2026-12-16 04:36:04 | 3184 | FF54997A73514FFFB0849EAA94BE817635838155CFE8E03663BD9B865E9175D5 |
| `Arduino328P_CH340C_Stage3_Standalone.pdf` | 2026-12-16 04:35:52 | 79663 | B036C331CE39AFE650D30DEC71E57FCA1C651FCF8E5D565C9FBE3D2C06C3AC4A |

## Limitation

The standalone design is electrically verified for its own interface sheet. The 23 isolated-label warnings must be reviewed again during future hierarchical integration with Stage 2. No claim is made about Stage 2 connectivity in this standalone build.
