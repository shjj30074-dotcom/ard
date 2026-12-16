# Stage 3 Report

## Phase 1 — API smoke test

Status: **PASS**.

Scratch project:

`C:\Users\Ahmed\Desktop\Arduino328P_API_SmokeTest`

The isolated Python 3.11 environment used `kicad-sch-api==0.5.6` with:

```powershell
$env:KICAD_SYMBOL_DIR='C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\share\kicad\symbols'
```

The API created a native schematic containing `MCU_Microchip_ATmega:ATmega328P-P` and `Device:R`, and `add_wire_between_pins("U1", "2", "R1", "1")` returned connected status `True`.

KiCad CLI exported:

- `Arduino328P_API_SmokeTest.net`
- `Arduino328P_API_SmokeTest.pdf`

The exported netlist contains both U1 pin 2 (`PD0_2`) and R1 pin 1 on `Net-(U1-PD0)`. Netlist and PDF exports returned exit code 0.

## Phase 2 — Stage 3 implementation

Status: **FAILED AND ROLLED BACK**.

Backup created before attempted editing:

`C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_stage3_20261216-004817`

The API added the requested new component set and produced a larger schematic/netlist, but the API load did not resolve the project’s custom `Arduino328P_CH340C_Custom` library. The resulting netlist contained unspecified custom U2 pins (`Pad??`) and therefore could not preserve the verified Stage 2 CH340C connectivity.

The attempted schematic was discarded and the native schematic was restored byte-for-byte from the Stage 3 backup. No corrupted Stage 3 schematic remains active.

## Validation consequence

Stage 3 netlist export technically completed, but it is invalid for this project because U2 custom pin identity was lost. ERC was also terminated after becoming unresponsive; no Stage 3 validation result is claimed.

The Stage 3 additions are not accepted into the project. No Stage 3 component, wire, or label change is considered completed.

## Required recovery before another attempt

The API script must explicitly load/register the custom symbol library before loading or saving the existing schematic, for example through the API symbol cache and the project’s `sym-lib-table`. The custom CH340C pin mapping must be revalidated in the exported netlist before any further edits are retained.

Final status: **NOT READY**. Stage 3 was not completed. The old UNO project and all backups were preserved.
