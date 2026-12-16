# Arduino328P_CH340C design validation

Status: NOT READY FOR REVIEW

## Native conversion attempt

The source is a KiCad legacy Eeschema Version 4 text schematic (`EESchema Schematic File Version 4`), not a native `.kicad_sch` file. KiCad 10.0.9 Schematic Editor opened it using the legacy import path, as shown in `legacy_import_screen.png`.

The import visibly contains an unresolved `??` symbol for the USB-C connector. No native `Arduino328P_CH340C.kicad_sch` was created by the editor save attempt; only the original `.sch` and its lock file remain. Therefore conversion did not complete and the design was not wired or validated as a native schematic.

The standalone directory contains a legacy Eeschema source (`Arduino328P_CH340C.sch`), project placeholder, wiring guide, purchase list, exported netlist, BOM, and ERC report. A native `.kicad_sch` has not been produced yet; the legacy source is an import starting point, not a validated finished schematic.

## Validation results

- Netlist export: command completed with exit code 0, but the exported netlist contains no resolved components or nets because the legacy library references were not resolved by the CLI export.
- BOM export: command completed with exit code 0, but the BOM is empty for the same reason.
- ERC: 12 errors, 0 warnings. All are dangling labels in the legacy source; this is not a meaningful electrical validation of the intended circuit.
- PCB: none created; DRC not applicable.

## Required correction before use

Open the legacy `.sch` in KiCad Schematic Editor, resolve/import the symbols, save as native `Arduino328P_CH340C.kicad_sch`, wire every pin explicitly, assign footprints, then rerun netlist, BOM, and ERC. Do not order parts or fabricate a PCB from the current files.

## Datasheet review

The WCH CH340 datasheet pinout was checked: 1 GND, 2 TXD, 3 RXD, 4 V3, 5 UD+, 6 UD-, 7 NC for CH340C, 8 OUT#, 13 DTR#, 15 R232, and 16 VCC. In 5 V operation, V3 requires the documented 100 nF bypass to GND; CH340C uses an internal oscillator. Source: WCH CH340 datasheet copy: https://docs.sparkfun.com/SparkFun_RTK_Facet_mosaic/assets/component_documentation/CH340DS1.PDF

Optiboot is not assumed in a blank ATmega328P-PU. The ISP header and fuse/bootloader programming procedure must be validated after native schematic conversion.
