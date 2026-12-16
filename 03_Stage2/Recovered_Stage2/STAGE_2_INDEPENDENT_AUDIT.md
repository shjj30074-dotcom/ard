# Stage 2 Independent Read-Only Audit

## Final verdict: FAIL

The exported netlist directly verifies the USB VBUS/fuse path, CC pull-downs, USB data, UART, reset coupling, and CH340C decoupling. However, the project has 30 ERC errors and 7 warnings, several required MCU pins are floating, USB SBU/shield handling is unresolved, CH340C inputs are floating, and the PTC/protection strategy is not adequately justified. This is not a clean or manufacturing-ready Stage 2 design.

No source schematic, project, backup, or export was modified. Fresh audit exports were written only to:

`C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage2_Independent_Audit_Results`

## Source and hash

The requested OneDrive backup path did not exist. The same selected file was found at:

`C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_stage3_20261216-004817\Arduino328P_CH340C_Clean.kicad_sch`

SHA-256: `6035DBF452AF8EDD09309CFBF15FD8D347DFBFB7512B7A299418F11762DF9852`

The Recovery copy at `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Recovery_Work\Arduino328P_CH340C_Clean.kicad_sch` has the same SHA-256.

## Component inventory

| Ref | Value | Footprint |
|---|---|---|
| C1 | 100nF CH340 V3 | Capacitor_THT:C_Disc_D5.0mm_W2.5mm_P5.00mm |
| C2 | 100nF CH340 VCC | Capacitor_THT:C_Disc_D5.0mm_W2.5mm_P5.00mm |
| C3 | 100nF DTR RESET | Capacitor_THT:C_Disc_D5.0mm_W2.5mm_P5.00mm |
| F1 | PTC 500mA provisional | Fuse:Fuse_1206_3216Metric |
| J1 | USB-C USB2.0 | Connector_USB:USB_C_Receptacle_HRO_TYPE-C-31-M-12 |
| R1 | 5.1k CC1 | Resistor_THT:R_Axial_DIN0207_L6.3mm_D2.5mm_P10.16mm_Horizontal |
| R2 | 5.1k CC2 | Resistor_THT:R_Axial_DIN0207_L6.3mm_D2.5mm_P10.16mm_Horizontal |
| R3 | 10k RESET | Resistor_THT:R_Axial_DIN0207_L6.3mm_D2.5mm_P10.16mm_Horizontal |
| SW1 | RESET | Button_Switch_THT:SW_PUSH_6mm |
| U1 | ATmega328P-PU | Package_DIP:DIP-28_W7.62mm |
| U2 | CH340C | Package_SO:SOIC-16_3.9x9.9mm_P1.27mm |

11 unique references are present in the BOM. All listed components have footprints.

## Netlist connection evidence

| Function | Direct netlist evidence | Assessment |
|---|---|---|
| USB VBUS through fuse | `Net-(F1-Pad1)`: J1 A4, A9, B4, B9 → F1 pin 1; `/+5V`: F1 pin 2 → U1 pins 7/20, U2 pin 16, C2 pin 1, R3 pin 2 | PRESENT AND VERIFIED |
| CC1 | J1 A5 → R1 pin 1; R1 pin 2 → `/GND` | PRESENT AND VERIFIED |
| CC2 | J1 B5 → R2 pin 1; R2 pin 2 → `/GND` | PRESENT AND VERIFIED |
| USB D+ | J1 A6/B6 → U2 pin 5 UD+ | PRESENT AND VERIFIED |
| USB D− | J1 A7/B7 → U2 pin 6 UD− | PRESENT AND VERIFIED |
| UART | U1 pin 2 ↔ U2 pin 2 TXD on `/UART_RX_NET`; U1 pin 3 ↔ U2 pin 3 RXD on `/UART_TX_NET` | PRESENT AND VERIFIED |
| DTR reset coupling | U2 pin 13 DTR# → C3 pin 1; C3 pin 2 → `/RESET` | PRESENT AND VERIFIED |
| RESET | `/RESET`: C3 pin 2, R3 pin 1, SW1 pin 1, U1 pin 1 | PRESENT AND VERIFIED |
| CH340 V3 decoupling | U2 pin 4 V3 ↔ C1 pin 1; C1 pin 2 → `/GND` | PRESENT AND VERIFIED |
| CH340 VCC decoupling | U2 pin 16 VCC ↔ C2 pin 1; C2 pin 2 → `/GND` | PRESENT AND VERIFIED |
| Ground | J1 A1/A12/B1/B12, C1/C2 pin 2, R1/R2 pin 2, SW1 pin 2, U1 pins 8/22, U2 pin 1 | PRESENT AND VERIFIED |

## USB-C pin audit

| J1 pins | Net / treatment | Result |
|---|---|---|
| A1, A12, B1, B12 | `/GND` | VERIFIED |
| A4, A9, B4, B9 | `Net-(F1-Pad1)` | VERIFIED duplicated VBUS |
| A5 | `Net-(J1-CC1)` → R1 → GND | VERIFIED |
| B5 | `Net-(J1-CC2)` → R2 → GND | VERIFIED |
| A6, B6 | `/USB_D+` → U2 pin 5 | VERIFIED duplicated D+ |
| A7, B7 | `/USB_D-` → U2 pin 6 | VERIFIED duplicated D− |
| A8 | unconnected | ERC error; USB SBU1 is intentionally unused but lacks an explicit documented NC strategy |
| B8 | unconnected | ERC error; USB SBU2 is intentionally unused but lacks an explicit documented NC strategy |
| SH | unconnected | ERC error; shield grounding strategy is absent |

## CH340C pin and datasheet review

The official CH340C SOP-16 pinout is: 1 GND, 2 TXD, 3 RXD, 4 V3, 5 UD+, 6 UD−, 7 NC, 8 OUT#/DTR# alternate function, 9 CTS#, 10 DSR#, 11 RI#, 12 DCD#, 13 DTR#, 14 RTS#, 15 R232, 16 VCC. The netlist matches U2 pins 1–6, 13, and 16 to those functions.

- Pin 7 NC is represented as `input+no_connect` and is appropriate.
- Pins 10, 11, and 12 are marked no-connect and do not generate ERC errors.
- Pin 8 OUT# is marked no-connect; this is acceptable only if the alternate output is intentionally unused and the selected CH340C lot/function does not require it.
- Pin 14 RTS# is marked no-connect; acceptable if hardware flow control is intentionally unused.
- Pin 9 CTS# and pin 15 R232 are unconnected but not marked no-connect, producing ERC errors. This is a design issue requiring an explicit datasheet-based treatment, such as a documented NC marker or defined mode/handshake connection.

## ERC review

Fresh report: `Stage2_ERC.rpt`. It contains 37 violations: 30 errors and 7 warnings. ERC command exit code was 0 because `--exit-code-violations` was not used; the report contents, not the exit code, are authoritative.

### Genuine electrical errors / design issues

- J1 SHIELD unconnected: unresolved USB shield grounding strategy.
- J1 A8 SBU1 unconnected: acceptable only if intentionally unused and explicitly documented/marked; currently an ERC error.
- J1 B8 SBU2 unconnected: same issue.
- U2 pin 15 R232 unconnected and not no-connect: genuine unresolved CH340C mode input.
- U2 pin 9 CTS# unconnected and not no-connect: genuine unresolved input treatment.
- U1 pin 21 AREF unconnected: required analog-reference handling is absent.
- U1 pin 7 VCC not driven: power-source/PWR_FLAG issue in the current schematic.
- U1 pin 8 GND not driven: ERC power treatment issue.
- U1 pins 14, 15, 16, 17, 18, 19, 9, 10, 23, 24, 25, 26, 27, 28, 4, 5, 6, 11, 12, and 13 are unconnected: required MCU I/O, crystal, and analog pins are not implemented in Stage 2.

These are 30 error messages total: 26 `pin_not_connected` errors, 2 `pin_not_driven` errors for U2 pins 15 and 9, and 2 `power_pin_not_driven` errors for U1 pins 7 and 8.

### Warnings

All 7 warnings are `label_multiple_wires`:

- `+5V` at (39.37,58.42): label touches more than one wire.
- `UART_TX_NET` at (69.85,97.79): label touches more than one wire.
- `USB_D+` at (69.85,102.87): label touches more than one wire.
- `USB_D-` at (69.85,105.41): label touches more than one wire.
- `+5V` at (124.46,158.75): label touches more than one wire.
- `GND` at (149.86,138.43): label touches more than one wire.
- `RESET` at (165.10,107.95): label touches more than one wire.

These warnings may not create a short, but they indicate ambiguous label geometry and should be corrected in a future native GUI cleanup without changing intended connectivity.

## Protection and fuse review

F1 is present as a 500mA provisional PTC between duplicated USB VBUS and +5V, but no hold/trip current, voltage rating, temperature derating, or USB inrush justification is documented. The USB-C connector has no visible ESD/TVS protection in the inventory or netlist. Shield is ungrounded. Therefore the protection strategy is incomplete and not adequately justified for a production or manufacturing claim.

## Library dependencies

The netlist references the project custom symbol library `Arduino328P_CH340C_Custom.kicad_sym` plus official KiCad libraries Connector, Device, MCU_Microchip_ATmega, and Switch. The BOM confirms standard footprints for all 11 references; no missing footprint is reported in the BOM. Symbol electrical pin types are present in the netlist and the CH340C mapping agrees with the official datasheet pinout cited above.

## Fresh audit artifacts

| Artifact | Path | Size | SHA-256 |
|---|---|---:|---|
| Netlist | `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage2_Independent_Audit_Results\Stage2.net` | 34990 | 588B07E372A1DE2A1C3126C58BF0B8DD9A735C3105ED356E028D646E2DC984B8 |
| BOM | `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage2_Independent_Audit_Results\Stage2_BOM.csv` | 841 | E3428B19036E3EA77039CD8C0E5AC76B57603131909D396192E2864AE3B16EFF |
| PDF | `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage2_Independent_Audit_Results\Stage2.pdf` | 69245 | 6EB80B28E420DC77213F0058892C782166F295C85AAC0168A7BDE9188681B182 |
| ERC | `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage2_Independent_Audit_Results\Stage2_ERC.rpt` | 5556 | F5A7E7165D5B2C8507602F66BE38EF8C8A1B393A6687B268BE3E0E66F724662E |

## Audit conclusion

FAIL. Stage 2 preserves and correctly wires its basic USB-UART-reset power path, but it does not yet contain the required Arduino-compatible clock, analog reference, GPIO, ISP, or complete unused-pin treatment. USB shield/SBU handling, ESD protection, PTC justification, power ERC treatment, and label geometry also require engineering decisions before integration or manufacturing use.
