# Stage 2 — USB-C + CH340C Integration

Date: 2026-12-16 00:26 UTC+2  
KiCad CLI: 10.0.9  
kicad-sch-api distribution: 0.5.6

## Backup

Created before editing:

`C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_20261216-002618\`

## Verified netlist connections

- `U2 pin 2 TXD` ↔ `U1 pin 2 PD0/RXD` on `/UART_RX_NET`.
- `U2 pin 3 RXD` ↔ `U1 pin 3 PD1/TXD` on `/UART_TX_NET`.
- `J1 A6/B6 D+` ↔ `U2 pin 5 UD+` on `/USB_D+`.
- `J1 A7/B7 D-` ↔ `U2 pin 6 UD-` on `/USB_D-`.
- `J1 A5 CC1` ↔ `R1 pin 1`; `R1 pin 2` is on GND.
- `J1 B5 CC2` ↔ `R2 pin 1`; `R2 pin 2` is on GND.
- `J1 A4/A9/B4/B9 VBUS` ↔ `F1 pin 1`; `F1 pin 2` ↔ `U2 pin 16 VCC` and the +5V-labelled rail.
- `U2 pin 4 V3` ↔ `C1 pin 1`; `C1 pin 2` ↔ GND.
- `U2 pin 16 VCC` ↔ `C2 pin 1`; `C2 pin 2` ↔ GND.
- `U2 pin 13 DTR#` ↔ `C3 pin 1`; `C3 pin 2` ↔ `U1 pin 1 RESET`.
- `U1 pin 1 RESET` ↔ `R3 pin 1` and `SW1 pin 1`; `R3 pin 2` ↔ +5V; `SW1 pin 2` ↔ GND.
- `U1 pins 7 VCC and 20 AVCC` are on +5V; pins 8 and 22 are on GND.

The exported netlist was inspected directly. No `/USB_D+`/`/USB_D-` short, USB data-to-power short, or +5V-to-GND short was found in the exported net groups.

## Intentional unconnected pins

- CH340C pins 7 NC, 8 OUT#, 9 CTS#, 10 DSR#, 11 RI#, 12 DCD#, 14 RTS#, and 15 R232 are left unconnected as requested.
- USB-C SBU1/SBU2 are no-connect.
- USB-C shield is not connected to a signal or power net; shield strategy remains pending.

## Footprints

- U1: `Package_DIP:DIP-28_W7.62mm`
- U2: `Package_SO:SOIC-16_3.9x9.9mm_P1.27mm`
- J1: `Connector_USB:USB_C_Receptacle_HRO_TYPE-C-31-M-12`
- F1: `Fuse:Fuse_1206_3216Metric` (package exists; electrical PTC part selection is provisional)
- R1–R3: `Resistor_THT:R_Axial_DIN0207_L6.3mm_D2.5mm_P10.16mm_Horizontal`
- C1–C3: `Capacitor_THT:C_Disc_D5.0mm_W2.5mm_P5.00mm`
- SW1: `Button_Switch_THT:SW_PUSH_6mm`

## Validation results

- Native schematic saved: PASS.
- Netlist export: PASS; `Arduino328P_CH340C_Clean.net` generated.
- BOM export: PASS; `Arduino328P_CH340C_Clean_BOM.csv` generated.
- PDF export: PASS; `Arduino328P_CH340C_Clean.pdf` generated.
- ERC: report generated; 40 violations total (29 errors, 11 warnings). Violations remain and were not suppressed.

## Pending / not verified

1. F1 is a provisional 500 mA PTC symbol/footprint pairing. A manufacturer part with verified hold/trip current, voltage, and USB inrush suitability must be selected.
2. No USB ESD protector was added. A specific device, symbol pin map, package footprint, and datasheet must be verified before insertion.
3. USB-C shield grounding strategy is intentionally unresolved.
4. No complete GPIO, analog, ISP, crystal, or D13 LED circuitry was added in this stage.
5. ERC is not a pass and the design is not ready for PCB fabrication or purchasing.
