# Arduino328P Integration Test

Date: 2026-12-16
KiCad CLI: 10.0.9
kicad-sch-api distribution: 0.5.6 (module reports 0.5.5)

## Scope

Isolated symbol, footprint, and limited connectivity test only. The clean project, its backup, and repository files were not modified. This is not a complete Arduino circuit.

## Symbols verified

- `MCU_Microchip_ATmega:ATmega328P-P` — placed as U1, value `ATmega328P-PU`.
- `Arduino328P_CH340C_Custom:CH340C` — placed as U2 using the existing custom library.
- `Connector:USB_C_Receptacle_USB2.0_16P` — placed as J1.
- `Device:C` — placed as C1.

### ATmega328P pin discovery

The API returned all 28 pins: 1 RESET/PC6, 2 PD0, 3 PD1, 4 PD2, 5 PD3, 6 PD4, 7 VCC, 8 GND, 9 XTAL1/PB6, 10 XTAL2/PB7, 11 PD5, 12 PD6, 13 PD7, 14 PB0, 15 PB1, 16 PB2, 17 PB3, 18 PB4, 19 PB5, 20 AVCC, 21 AREF, 22 GND, 23 PC0, 24 PC1, 25 PC2, 26 PC3, 27 PC4, 28 PC5.

### CH340C pin discovery

1 GND; 2 TXD; 3 RXD; 4 V3; 5 UD+; 6 UD-; 7 NC; 8 OUT#; 9 CTS#; 10 DSR#; 11 RI#; 12 DCD#; 13 DTR#; 14 RTS#; 15 R232; 16 VCC.

### USB-C pin discovery

A1 GND, A4 VBUS, A5 CC1, A6 D+, A7 D-, A8 SBU1, A9 VBUS, A12 GND, B1 GND, B4 VBUS, B5 CC2, B6 D+, B7 D-, B8 SBU2, B9 VBUS, B12 GND, SH SHIELD.

## Footprints verified

- `Package_DIP:DIP-28_W7.62mm`
- `Package_SO:SOIC-16_3.9x9.9mm_P1.27mm`
- `Connector_USB:USB_C_Receptacle_HRO_TYPE-C-31-M-12`
- `Capacitor_THT:C_Disc_D5.0mm_W2.5mm_P5.00mm`

All four footprint files exist in the installed KiCad 10 footprint libraries.

## Netlist-proven connections

- `/UART_RX_NET`: U1 pin 2 PD0 joined to U2 pin 2 TXD.
- `/UART_TX_NET`: U1 pin 3 PD1 joined to U2 pin 3 RXD.
- `/USB_DPLUS_NET`: J1 A6 and B6 joined to U2 pin 5 UD+.
- `/USB_DMINUS_NET`: J1 A7 and B7 joined to U2 pin 6 UD-.
- `/DTR_TEST_NET`: U2 pin 13 DTR# joined to C1 pin 1.

The exported netlist is `Arduino328P_Integration_Test.net`; these nodes were inspected directly.

## Validation commands/results

```text
kicad-cli sch export netlist --output Arduino328P_Integration_Test.net Arduino328P_Integration_Test.kicad_sch
exit code: 0

kicad-cli sch export bom --output Arduino328P_Integration_Test_BOM.csv Arduino328P_Integration_Test.kicad_sch
exit code: 0

kicad-cli sch erc --severity-all --output Arduino328P_Integration_Test_ERC.rpt Arduino328P_Integration_Test.kicad_sch
report generated; 53 errors, 4 warnings

kicad-cli sch export pdf --output Arduino328P_Integration_Test.pdf Arduino328P_Integration_Test.kicad_sch
exit code: 0
```

## ERC interpretation

The 53 errors and 4 warnings are expected for this intentionally incomplete test. They include unconnected ATmega pins, undriven VCC/AVCC/GND power inputs, unconnected capacitor pin 2, and incomplete USB/CH340C power/control wiring. No ERC violations were suppressed.

## Status

Symbol and footprint loading: PASS.
Limited net connectivity export: PASS.
Complete circuit validation: NOT TESTED.
PCB readiness: NOT READY.
