# Stage 3 Electrical Review

Date: 2026-12-16

## Status

PASS WITH ISSUES. The Stage4 schematic was reviewed without changing the schematic or the Stage3-to-U1 interface labels.

## Protection and baseline

- Current schematic hash before review: `BA5DAAC687755A4AC900253F81C9B33DB0CF99D484DC7B6653B751B3022BDFF0`.
- Safety backup: `Arduino328P_CH340C_Clean_BEFORE_STAGE3_REVIEW_20261216-080105.kicad_sch`.
- Backup hash: `BA5DAAC687755A4AC900253F81C9B33DB0CF99D484DC7B6653B751B3022BDFF0`.
- Fresh netlist: `STAGE3_REVIEW_BASELINE.net`, export exit 0.
- Fresh ERC: `STAGE3_REVIEW_BASELINE_ERC.rpt`, 62 violations: 29 errors and 33 warnings. KiCad returned exit code 5 because violations were present; this is not an ERC pass.

## Verified current topology

- Root `/+5V`: F1 output, U1 VCC pin 7, U1 AVCC pin 20, U2 VCC pin 16, and the existing root decoupling.
- Root `/GND`: U1 GND pins 8 and 22, U2 GND pin 1, USB-C ground pins, CC pull-down grounds, and root capacitors.
- U2 pin 4 V3 is connected to C1, with C1 returning to GND.
- U2 pin 16 VCC is connected to `/+5V` with C2 decoupling to GND.
- U2 pin 2 TXD and pin 3 RXD preserve the existing UART crossover.
- U2 pin 5 UD+ is on `/USB_D+`; U2 pin 6 UD- is on `/USB_D-`.
- U2 pin 13 DTR# remains on the existing C3 reset-coupling net.
- U2 pins 7, 8, 9, 10, 11, 12, 14 and 15 are electrically open in the exported netlist. No external crystal was added.
- Stage3 contains the 16 MHz crystal, two 22 pF capacitors, AREF capacitor, decoupling, bulk capacitor, ISP connector, LED and headers with unique references.

## ATmega power review

U1 pins 7 and 20 are electrically on `/+5V`; pins 8 and 22 are on `/GND`. The ERC power-driver error is therefore a declaration/source issue, not an observed missing U1 power connection. Adding a `PWR_FLAG` requires native GUI placement on the actual powered rail and was not applied during this review.

The Stage3 child currently has a separate `+5V` net in the flattened netlist, distinct from root `/+5V`; its interface labels, including power and MCU signals, remain awaiting the user's manual hierarchy connections. AREF is not directly tied to +5V in the Stage3 sheet.

## CH340C review

The custom symbol pin mapping matches the WCH CH340C package table: 1 GND, 2 TXD, 3 RXD, 4 V3, 5 UD+, 6 UD-, 7 NC, 8 OUT#, 9 CTS#, 10 DSR#, 11 RI#, 12 DCD#, 13 DTR#, 14 RTS#, 15 R232, 16 VCC.

The current open-pin treatment is conservative: pin 7 NC and unused modem/control pins are not driven; pin 15 R232 is left open, relying on its internal pull-down for ordinary UART mode. Pin 8 OUT# is not connected to RESET. No datasheet-supported reason was found to ground unused outputs or short control pins together.

## USB review

- CC1 and CC2 each retain an individual 5.1 kOhm pull-down to GND.
- USB VBUS remains routed through the provisional F1 500 mA PTC to `/+5V`.
- USB D+ and D- remain separate and correctly connected to U2 pins 5 and 6.
- SBU1/SBU2 and the connector shield remain unconnected. This is not silently converted to a signal or power connection; shield grounding remains a mechanical/EMI decision.

## ESD decision

No USBLC6-2 symbol or footprint was found in the installed KiCad 10 libraries. The verified candidate is ST USBLC6-2P6 / USBLC6-2SC6, using the official DS4260 pin mapping and datasheet, but it was not added because the local symbol/footprint could not be verified for native GUI placement. This remains pending.

Official references:

- [WCH CH340 datasheet](https://www.wch-ic.com/downloads/CH340DS1_PDF.html)
- [ST USBLC6-2 DS4260](https://www.st.com/resource/en/datasheet/usblc6-2.pdf)
- [Microchip ATmega328P datasheet](https://ww1.microchip.com/downloads/en/DeviceDoc/Atmel-7810-Automotive-Microcontrollers-ATmega328P_Datasheet.pdf)

## PTC decision

F1 remains `PTC 500mA provisional`, footprint `Fuse:Fuse_1206_3216Metric`. No manufacturer part number, hold/trip current, resistance, voltage rating, temperature derating, or complete board load budget is present, so the part is not approved.

## ERC classification

- Genuine/current: root +5V power-driver declaration; unconnected shield/SBU and unused CH340C pins as reported by the symbol/ERC configuration.
- Expected pending manual work: isolated Stage3 interface labels and all Stage3-to-U1 mappings.
- Engineering decisions pending: shield grounding, ESD device, PTC selection, and final crystal load-capacitor validation.
- Existing label geometry and local/global-label warnings remain documented; no exclusions or suppression were added.

## Exports and persistence

The schematic was not modified in this review. The fresh netlist export succeeded. Existing BOM/PDF exports remain available; no new schematic content was generated. The saved schematic hash remains unchanged after review.

## Files changed in this review

- Added this report.
- Added the timestamped safety backup above.
- No schematic, project, symbol library, Stage3 source, or existing backup was modified.
