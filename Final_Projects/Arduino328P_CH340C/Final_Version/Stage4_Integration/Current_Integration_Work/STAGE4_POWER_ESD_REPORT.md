# Stage 4 Power, ESD and Component Engineering Review

Date: 2026-12-16

## Verdict

PASS WITH ISSUES. No schematic content was changed because the only safe power correction requires an unambiguous native-GUI placement on the root `/+5V` rail, and the available view did not identify that endpoint safely. Stage3 interface labels were not touched.

## Protection and validation

- Schematic hash before and after: `BA5DAAC687755A4AC900253F81C9B33DB0CF99D484DC7B6653B751B3022BDFF0`.
- Safety backup: `Arduino328P_CH340C_Clean_BEFORE_STAGE4_POWER_ESD_20261216-080734.kicad_sch`.
- Fresh netlist: `STAGE4_POWER_BASELINE.net`, exit 0, 64,600 bytes.
- Fresh ERC: `STAGE4_POWER_ESD_ERC.rpt`, completed with exit code 5; 62 violations = 29 errors and 33 warnings.
- Fresh BOM: `STAGE4_POWER_ESD_BOM.csv`, exit 0, 25 rows.
- Fresh PDF: `STAGE4_POWER_ESD.pdf`, exit 0.

## Power-source decision

The flattened netlist proves:

`J1 A4/A9/B4/B9 -> Net-(F1-Pad1) -> F1 pin 2 -> /+5V`.

`/+5V` contains F1 pin 2, U1 VCC pin 7, U1 AVCC pin 20, U2 VCC pin 16, C2 and R3. Because F1 is passive, a `PWR_FLAG` on the actual root `/+5V` rail is electrically justified to declare the USB-fed rail as a source for ERC. It was not placed because the exact native-GUI rail endpoint was not unambiguous; no arbitrary flag was added.

The separate Stage3 `+5V` net was not connected to root `/+5V`, as requested.

## USB ESD decision

No `USBLC6-2` symbol or footprint exists in the installed KiCad library search. The verified candidate remains ST USBLC6-2P6 / USBLC6-2SC6. It must be added only after selecting the exact package variant and verified local symbol/footprint:

- Pin 1 I/O1 and pin 6 I/O1: USB D+ path.
- Pin 3 I/O2 and pin 4 I/O2: USB D- path.
- Pin 2: GND.
- Pin 5: VBUS.

No ESD component was added or guessed. Reference: [ST DS4260](https://www.st.com/resource/en/datasheet/usblc6-2.pdf).

## PTC review

F1 remains `PTC 500mA provisional`, `Fuse:Fuse_1206_3216Metric`. The design contains no manufacturer part number or load budget for the MCU, CH340C, LEDs, headers, or external loads. Hold current, trip current, resistance, voltage rating, thermal derating, and USB inrush therefore cannot be approved.

## Shield and SBU

SBU1/SBU2 remain intentionally unused for this USB 2.0 design. The shield remains electrically open pending a mechanical/EMI decision. Options are chassis/shield ground, direct signal ground, or an optional 0-ohm/RC link; none was applied without confirmed connector/mechanical intent.

## ERC classification

- Root `/+5V` power-driver declaration: genuine unresolved issue; candidate correction is one justified `PWR_FLAG` on `/+5V`.
- Stage3 isolated interface labels: expected pending manual user wiring.
- USB shield/SBU and unused CH340C pins: intentional or engineering-decision items, not silently suppressed.
- Existing label-geometry and local/global-label warnings remain.

## Files changed

- Added this report.
- Added the timestamped safety backup.
- No schematic, project, symbol library, Stage3 source, or existing backup was modified.

