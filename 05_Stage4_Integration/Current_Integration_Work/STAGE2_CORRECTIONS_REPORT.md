# Stage 2 Corrections Report

Date: 2026-12-16

## Scope

Only the existing Stage4 workspace was inspected and edited:

`C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage4_Integration_Work`

The root schematic is the Stage 2 copy. `Stage3_Standalone` remains a separate schematic and was not edited.

## Files inspected and hashes

| File | SHA-256 |
|---|---|
| `Arduino328P_CH340C_Clean.kicad_sch` before GUI edit | `6035DBF452AF8EDD09309CFBF15FD8D347DFBFB7512B7A299418F11762DF9852` |
| `Arduino328P_CH340C_Clean.kicad_sch` after GUI edit | `604C5CFA10CD11D9169F4A6B141C1D443879D426A8F05C3B4B2B25943BE5AED9` |
| `Stage3_Standalone/Arduino328P_CH340C_Stage3_Standalone.kicad_sch` | `36255D3024164D0D6BE7CB9A16E50D0F299A671CE5515B2C30D0AD797F93A072` |

The original Stage 2 source and latest Stage 3 backup were checked and remain unchanged:

- `C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean\Arduino328P_CH340C_Clean.kicad_sch`: `6035DBF452AF8EDD09309CFBF15FD8D347DFBFB7512B7A299418F11762DF9852`
- `C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_stage3_20261216-004817\Arduino328P_CH340C_Clean.kicad_sch`: same hash

## Reference inventory

Root Stage 2 references include U1/U2, J1, F1, R1–R3, C1–C3, and SW1. The standalone Stage 3 schematic includes J1–J5, C1–C6, D1, R1, Y1, plus power symbols. These references overlap and would conflict in a multi-sheet design unless annotated separately. No multi-sheet integration was created.

## GUI modifications made

Using KiCad Eeschema GUI only:

- Added a no-connect marker at USB-C SBU1/A8 endpoint.
- Added a no-connect marker at USB-C SBU2/B8 endpoint.
- Added a no-connect marker at CH340C CTS#/pin 9 endpoint.
- Added a no-connect marker at CH340C R232/pin 15 endpoint.

The pin-15 marker is reflected in the fresh netlist as `input+no_connect`. The fresh ERC still reports pin-not-connected errors for SBU1, SBU2, and CTS#, so those three marker placements are not electrically proven attached and remain a cleanup blocker. No symbol pin types were changed.

No PTC value, footprint, power path, shield connection, CH340C pinout, or existing Stage 2 wiring was changed.

## USB ESD evaluation

The installed official symbol was inspected:

- Symbol: `Power_Protection:USBLC6-2SC6`
- Datasheet property: `https://www.st.com/resource/en/datasheet/usblc6-2.pdf`
- Symbol mapping: 1 I/O1, 2 GND, 3 I/O2, 4 I/O2, 5 VBUS, 6 I/O1
- Footprint property: `Package_TO_SOT_SMD:SOT-23-6`
- Installed footprint contains pads 1–6.

The symbol was placed temporarily in the GUI and immediately undone. It was not left in the schematic because the existing direct USB D+/D− wires would need to be deleted and rerouted through pins 1/6 and 3/4; that operation could not be safely verified with the available GUI endpoint precision. Therefore no ESD component was added.

## Fresh validation

Fresh outputs:

- `Stage4_CLEANUP.net` — netlist export exit code 0, 34,999 bytes.
- `Stage4_CLEANUP_ERC.rpt` — ERC command exit code 0, 5,565 bytes. The command was run without `--exit-code-violations`; exit code 0 is not a clean-design claim.

ERC totals: **38 messages: 28 errors, 10 warnings**.

Main remaining categories:

- 25 `pin_not_connected` errors, including USB shield, SBU1, SBU2, CTS#, AREF, and unused MCU GPIOs.
- 2 `power_pin_not_driven` errors for ATmega VCC and GND.
- 1 `pin_not_driven` error for CH340C CTS#.
- 4 `no_connect_dangling` warnings.
- 7 `label_multiple_wires` warnings.

The fresh netlist still proves the existing critical Stage 2 connectivity, including the CH340C symbol with the verified 16-pin mapping, USB VBUS/GND/data nets, UART nets, reset path, and power/decoupling components. It also shows separate unconnected nets for J1 SBU1/SBU2 and U2 CTS#/R232; it does not prove the three newly attempted markers are attached.

## Power-protection decision

The existing 500 mA PTC remains provisional. No manufacturer part or value change was made. Hold current, trip current, resistance, voltage rating, USB load budget, external-header load, and temperature derating still require engineering review.

## Files created or changed in this workspace

Changed/created by this task:

- `Arduino328P_CH340C_Clean.kicad_sch` — native GUI no-connect edits.
- `Stage4_CLEANUP.net` — fresh CLI netlist.
- `Stage4_CLEANUP_ERC.rpt` — fresh CLI ERC report.
- `Stage4_CLEANUP_NETLIST.stdout.txt`
- `Stage4_CLEANUP_NETLIST.stderr.txt` (empty or not emitted by KiCad)
- `Stage4_CLEANUP_ERC.stdout.txt`
- `STAGE2_CORRECTIONS_REPORT.md` — this report.

Not modified:

- Original Stage 2 source and its backup.
- `Stage3_Standalone/Arduino328P_CH340C_Stage3_Standalone.kicad_sch`.
- `Arduino328P_CH340C_Custom.kicad_sym` and `sym-lib-table`.
- Any original UNO project, repository files, or PCB files.

## Final assessment

**NOT READY.** The requested corrections are only partially verified: SBU1, SBU2, and CTS# still produce ERC errors; the USB shield remains unconnected; USB ESD protection is pending safe GUI rerouting; power-driver errors and existing label warnings remain; and no PCB or manufacturing validation was performed.
