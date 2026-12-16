# Stage 3 report

## Targeted ERC classification

The latest ERC report contains 33 violations: 4 errors and 29 warnings.

### Electrical errors (4)

- `power_pin_not_driven`: `#PWR026` pin 1 at 121.92,57.15 mm.
- `pin_not_driven`: `U4` pin 21 `AREF` at 147.32,85.09 mm. This was not addressed with a PWR_FLAG; AREF remains intended as an analog input with its capacitor to ground.
- `power_pin_not_driven`: `U4` pin 20 `AVCC` at 147.32,87.63 mm.
- `power_pin_not_driven`: `#PWR037` pin 1 at 242.57,99.06 mm.

### Warning classifications (29)

- Missing `Arduino UNO` footprint library: `S1` (`TS06-667-30-BK-100-G-SMT-TR`).
- Missing `Arduino UNO` symbol library: `S1` and `U4` (`ATMEGA328P-PU`).
- Library symbol mismatches: `RN2`, `RN1`, `RN4` (`R_Pack04_Split`) and `JP1` (`SolderJumper_2_Open`).
- Unplaced units: `RN2` units A/B/C, `RN1` units A/B/C, and `RN4` units C/D.
- Isolated global labels: `AREF`, `M8RXD`, `M8TXD`, `SS`, `IO9`, `IO8`, `AD5/SCL`, `AD4/SDA`, `AD3`, `AD2`, `AD1`, `AD0`, `IO7`, `IO6`, `IO5`, `IO4`, `IO3`, and `IO2`.

The four electrical errors were not corrected because the native GUI placement operation did not complete successfully during this pass. No PWR_FLAG was added to AREF, no exclusions were added, and no circuitry or connectivity was intentionally changed.

## Fresh CLI results

Using KiCad 10.0.9 `kicad-cli.exe`:

| Artifact | Exit code | Size |
|---|---:|---:|
| `Arduino328P_CH340C_Stage3.net` | 0 | 37,673 bytes |
| `Arduino328P_CH340C_Stage3_BOM.csv` | 0 | 855 bytes |
| `Arduino328P_CH340C_Stage3_ERC.rpt` | 5 | 4,871 bytes |
| `Arduino328P_CH340C_Stage3.pdf` | 0 | 107,504 bytes |

ERC still reports 33 violations, so Stage 3 is not claimed complete. The original project and backups were not modified.
