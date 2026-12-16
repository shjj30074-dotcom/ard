# Multi-sheet Stage 3 Investigation

## Result: Disposable hierarchy passed; production integration blocked

### Verified Stage 2 source

The source netlist is:

`C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Recovery_Work\Arduino328P_CH340C_Clean.net`

It contains the complete Stage 2 references `C1, C2, C3, F1, J1, R1, R2, R3, SW1, U1, U2` and the expected USB, UART, reset, CC, VBUS, +5V, and GND connections.

Relevant existing netlist evidence:

- U1 pin 9: `unconnected-(U1-XTAL1{slash}PB6-Pad9)`
- U1 pin 10: `unconnected-(U1-XTAL2{slash}PB7-Pad10)`
- U1 pin 21: `unconnected-(U1-AREF-Pad21)`
- U1 pin 19: `unconnected-(U1-PB5-Pad19)`
- U1 pins 17 and 18 are not exposed as named interface nets in the current Stage 2 source.
- RESET is `/RESET`; +5V is `/+5V`; GND is `/GND`.

### Disposable child-sheet test

The `kicad-gen` example in the disposable workspace was a native KiCad multi-sheet project. KiCad 10 CLI exported one flattened netlist containing:

`D101, D201, J1, R101, R201`

and ERC returned exit code 0 with zero violations. This proves that KiCad 10 supports the generated root/child hierarchy and flattened export.

### Technical blocker

A root sheet cannot connect a Stage 3 sheet to arbitrary internal pins of an unchanged Stage 2 child. The existing Stage 2 child has no interface labels at XTAL1, XTAL2, AREF, PB5/SCK, MOSI, or MISO; several are explicitly unconnected. Matching labels on the root or Stage 3 sheet would therefore not join those pins.

Production use of this architecture requires a copied Stage 2 child schematic to be edited at the actual U1 pins, adding global or hierarchical interface labels while preserving the original USB/CH340C circuitry. That child edit must then be validated against the original netlist. No such production edit was made.

No production multi-sheet project was created, no source or previous workspace was modified, and PCB design was not started.
