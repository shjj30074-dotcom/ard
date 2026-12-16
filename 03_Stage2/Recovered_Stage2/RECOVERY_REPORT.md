# Stage 2 Recovery Report

## Selected source

Selected complete Stage 2 source:

`C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_stage3_20261216-004817\Arduino328P_CH340C_Clean.kicad_sch`

SHA-256:

`6035DBF452AF8EDD09309CFBF15FD8D347DFBFB7512B7A299418F11762DF9852`

This is the newest genuine Stage 2 candidate among the specified backups. It was copied, without modification, into `Arduino328P_CH340C_Recovery_Work` together with its project, schematic, custom symbol library, symbol table, and associated Stage 2 artifacts.

## Candidate verification

Temporary netlists were generated outside the source backups with KiCad 10.0.9:

```powershell
kicad-cli.exe sch export netlist -o candidate1.net C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_stage3_20261216-004817\Arduino328P_CH340C_Clean.kicad_sch
kicad-cli.exe sch export netlist -o candidate2.net C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_cleanup_20261216-003703\Arduino328P_CH340C_Clean.kicad_sch
kicad-cli.exe sch export netlist -o candidate3.net C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_20261216-002618\Arduino328P_CH340C_Clean.kicad_sch
```

All three commands returned exit code 0. Candidate 1 and candidate 2 both contained `CH340C` and USB-related content. Candidate 3 was an earlier incomplete file: it did not contain USB text in its netlist and was rejected.

## Selected Stage 2 component references and values

- `C1` — `100nF CH340 V3`
- `C2` — `100nF CH340 VCC`
- `C3` — `100nF DTR RESET`
- `F1` — `PTC 500mA provisional`
- `J1` — `USB-C USB2.0`
- `R1` — `5.1k CC1`
- `R2` — `5.1k CC2`
- `R3` — `10k RESET`
- `SW1` — `RESET`
- `U1` — `ATmega328P-PU`
- `U2` — `CH340C`

## Connectivity evidence

The selected temporary netlist includes:

- USB-C `J1` with `VBUS`, `GND`, `CC1`, `CC2`, `D+`, and `D-` pins.
- CH340C `U2` with `TXD`, `RXD`, `UD+`, and `UD-` pins.
- USB differential nets `/USB_D+` and `/USB_D-` connecting the USB connector to CH340C.
- UART nets connecting CH340C TXD/RXD to the ATmega UART pins.
- `/RESET` net, `R3` reset pull-up, `C3` DTR reset capacitor, and `SW1` reset switch.
- `+5V` and `GND` power networks.
- CC1/CC2 pull-down resistors `R1` and `R2`.

## Candidate comparison

The cleanup backup contains an equivalent complete Stage 2 reference set and also exports USB/CH340C content, but its schematic SHA-256 is `954B8EADCC2A54E0BE6199A18F832DB732E74888CC06BB1BB69F8DA9E229AB4F`. The stage3-timestamped backup was selected because it is newer and contains the same complete Stage 2 design plus the associated cleanup artifacts.

The oldest backup at `C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_20261216-002618` was rejected because its temporary netlist lacked USB content.

## Scope and limitations

No Stage 3 circuitry was added. No original or backup file was modified. The current incomplete Stage 3 folder was not overwritten. This recovery restores a verified Stage 2 source only; it is not an electrical or manufacturing-readiness claim.
