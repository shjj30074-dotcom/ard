# Arduino328P_CH340C_Native validation

Status: NOT READY

## Latest integration attempt (2026-12-15)

The native schematic was rechecked before editing. It still contains only the ATmega328P-oriented seed and has no CH340C or USB-C symbols/nets. The custom CH340C library remains KiCad-parser validated, but the installed KiCad directories did not expose a standard USB-C receptacle symbol or footprint that could be verified for exact A6/B6 (D+), A7/B7 (D-), VBUS, GND, and CC contact mapping. No schematic edit was made and no connector pin mapping was guessed.

Consequently, no fresh post-integration netlist, BOM, or ERC run was produced: the existing exports remain unchanged and still do not represent the requested CH340C/USB-C circuit. The existing ERC result remains 4 errors plus warnings. Integration is blocked until a verified USB-C symbol/footprint is available or explicitly selected for review.

## Official KiCad USB-C verification

The installed KiCad 10.0.9 libraries were inspected. The requested symbol exists in the official Connector library as `Connector:USB_C_Receptacle_USB2.0_16P`.

The locally available candidate footprint is `Connector_USB:USB_C_Receptacle_HRO_TYPE-C-31-M-12`. Its pad definitions were inspected directly. It contains A1/A12/B1/B12 ground pads, A4/A9/B4/B9 VBUS pads, A5 CC1, B5 CC2, A6/B6 D+, A7/B7 D-, A8/B8 SBU, and four SH mechanical shell pads. Its pad arrangement and dimensions correspond to the HRO TYPE-C-31-M-12 manufacturer drawing: the manufacturer pin table identifies the same signal assignments and the recommended PCB layout identifies the same twelve contact-pad groups and four shell mounting slots. The footprint therefore passes the local pad-number and datasheet mapping check.

This verification does not constitute schematic integration. The native schematic still contains no placed USB-C connector or CH340C instance, so no post-integration exports or ERC result can honestly be reported. No schematic or PCB content was altered in this attempt.

## Native editing attempt

The existing `Arduino328P_CH340C_Native.kicad_sch` was opened with KiCad 10.0.9. No symbols, wires, footprints, or schematic records were changed because reliable interactive placement/wiring control was unavailable in the execution environment. No guessed S-expression records were injected. The native schematic remains preserved and the existing netlist, BOM, and ERC report remain pre-integration artifacts.

## Follow-up completion attempt

## Custom CH340C symbol library

Created `Arduino328P_CH340C_Custom.kicad_sym` and project `sym-lib-table`. KiCad 10.0.9 symbol upgrade/parser accepted it with exit code 0 and produced `Arduino328P_CH340C_Custom.validated.kicad_sym`.

The symbol explicitly defines pins 1–16 with CH340C-specific pin 7 `NC`, pin 8 `OUT#`, pin 13 `DTR#`, pin 15 `R232`, and pin 16 `VCC`. It does not connect pin 8 or pin 15 internally and does not map pin 7 as an oscillator pin. The footprint property is `Package_SO:SOIC-16_3.9x9.9mm_P1.27mm`.

The symbol has not yet been placed into the existing schematic, and no CH340C/USB-C connectivity has been added. Existing schematic exports therefore remain unchanged and do not contain CH340C.

The existing native file was inspected without recreating or modifying its valid seed circuitry. It contains U4 ATmega328P-PU, crystal/reset/ISP-related circuitry and existing power symbols, but no CH340C or USB-C connector. The current BOM confirms this: it contains no CH340C and no USB-C receptacle.

No safe native edit was applied because the installed standard-library path did not expose a verified CH340C symbol that could be placed with the required pin mapping. Adding a generic or hand-edited symbol would risk confusing pin 8 OUT# with pin 13 DTR#, which is specifically prohibited.

Current exports remain populated: netlist 37,801 bytes and BOM 855 bytes. The existing ERC report remains 4 errors plus warnings, including undriven power pins, AREF, missing `Arduino UNO` library references, symbol mismatches, missing units, and isolated labels. None were suppressed.

Required remaining work: add or verify a WCH CH340C symbol/library, add USB-C and CC/power/ESD circuitry, wire UART/DTR/RESET and decoupling, assign verified footprints, then regenerate netlist/BOM/ERC. No PCB or purchasing action has been taken.

## Native file status

`Arduino328P_CH340C_Native.kicad_sch` is a genuine native KiCad schematic and opens in Eeschema. Visual evidence is saved as `native_schematic_screen.png`. It is a native ATmega328P-oriented seed copied from an existing native KiCad schematic; it is not yet the requested new CH340C/USB-C design.

The legacy `.sch` was not imported or converted for this native file.

## Exports

- Netlist: `Arduino328P_CH340C_Native.net`, non-empty (37,801 bytes).
- BOM: `Arduino328P_CH340C_Native_BOM.csv`, non-empty (855 bytes).
- ERC: `Arduino328P_CH340C_Native_ERC.rpt` was generated before the bounded process became unresponsive; it reports 4 errors and multiple warnings.

ERC errors include undriven power pins and AREF. Warnings include missing local `Arduino UNO` libraries, symbol mismatches, missing units, and isolated labels. They were not suppressed.

## Missing required design content

The native schematic does not yet contain a CH340C, USB-C connector, CC1/CC2 pull-downs, USB VBUS/PTC path, CH340C V3/VCC capacitors, USB D+/D− wiring, or a verified CH340C DTR# reset path. Therefore the exported netlist/BOM are populated but do not represent the requested complete circuit.

No PCB was created. No components were ordered.

The WCH CH340 datasheet pinout used for the design requirements is: 1 GND, 2 TXD, 3 RXD, 4 V3, 5 UD+, 6 UD−, 7 NC, 8 OUT#, 13 DTR#, 15 R232, 16 VCC. Source: https://docs.sparkfun.com/SparkFun_RTK_Facet_mosaic/assets/component_documentation/CH340DS1.PDF
