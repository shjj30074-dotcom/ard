# Project status

**Overall: NOT READY FOR FABRICATION.** This archive contains useful recovered stages and evidence, but no completed, independently verified, manufacturable standalone board.

## What is present and what the evidence says

| Area | Observed state | Evidence / limitation |
|---|---|---|
| Original design | Legacy Eeschema `.sch`, an older native KiCad seed, a SimulIDE model, notes, and review artifacts are preserved. | The original/native validation report is marked NOT READY. It records unresolved legacy imports/library issues. |
| Stage 1 | Stage 1-named netlist/BOM/ERC exports are preserved. | No independent Stage 1 schematic/project folder or Stage 1 report was found. |
| Stage 2 | USB-C/CH340C/UART/reset/power foundation and project-specific CH340C symbol are present. | Fresh KiCad 10.0.9 ERC on the recovered schematic reports 30 errors and 7 warnings. The audit identifies unresolved MCU pins, AREF, CH340C CTS#/R232 treatment, USB SBU/shield, power-driver declarations, and label geometry. |
| Stage 3 standalone | Interface sheet includes crystal, capacitors, ISP, D13 LED, digital/analog headers, and a power header. | Fresh ERC reports 0 errors and 23 isolated external-interface warnings. It does not contain the ATmega328P and does not prove Stage 2 integration. |
| Stage 4 integration | Hierarchical Stage 3 child reference resolves in this archive; a fresh netlist export succeeds (64,610 bytes). | Fresh ERC reports 29 errors and 33 warnings. Parsing/export success is not electrical sign-off; the documented net mapping and integration blockers remain. |
| PCB | Two local `.kicad_pcb` files were found; both are the same 79-byte header-only board shell. | Fresh DRC reports `invalid_outline` (no `Edge.Cuts` edges), 0 unconnected items, and 0 footprint errors because the board contains no layout items. This is not a successful PCB review. |
| Firmware | One `.ino` smoke test and three named HEX artifacts are preserved. | Reports conflict: an earlier compile could not start, while a later report claims a successful CLI build. The current sketch-to-HEX provenance is unverified; active simulation, USB enumeration, and hardware upload were not verified. The `.simu` model points to an absolute original Downloads `build/Arduino328P_CH340C.hex` path that is absent from the archive. |
| Custom libraries | Project-specific CH340C `.kicad_sym` versions and local `sym-lib-table` files are preserved. | All 24 checked `${KIPRJMOD}` symbol-library references in the archived tables resolve. No project-specific footprint table or `.kicad_mod` was found in the recovered project sources. Historical reports for the older native seed still record unresolved “Arduino UNO” library/symbol issues. |
| Datasheets / manufacturing | Engineering notes cite external datasheets, but no downloaded component datasheet was found in the scoped project folders. | No Gerber, drill, or pick-and-place files were found. Manufacturing readiness has not been verified. |

## Verified design facts and open decisions

- The Stage 2 netlist/audit records the USB-C duplicated VBUS, GND, D+, and D- contacts; independent 5.1 kOhm CC pull-downs; CH340C USB/UART; DTR#-to-reset coupling; and local CH340C decoupling.
- The Stage 3 audit records 14 unique references, the intended DIP-28/ISP/header mappings, a 16 MHz crystal, and two 22 pF load capacitors. No crystal manufacturer part number or load-capacitance calculation is available.
- The Stage 4 review leaves the PTC as “500mA provisional” without a selected manufacturer part or board load budget. A USB ESD part is not fitted. USB shield grounding and SBU treatment remain open.
- CH340C CTS# and R232 treatment must be resolved from the exact selected device datasheet. The archive does not establish a final production pin treatment.
- The existing Stage 4 report explains that Stage 3 labels/interfaces were not fully joined to the Stage 2 MCU. The fresh ERC still has violations, so identical signal names or hierarchical sheet presence must not be treated as proof of the required MCU connectivity.
- The Stage 4 `sym-lib-table` resolves to the local `Arduino328P_CH340C_Custom.kicad_sym` included beside the project. Standard KiCad symbol/footprint libraries are still required. No custom footprint library was recovered.

## What remains before manufacturing

1. Complete and document the full Stage 2-to-Stage 3 net mapping, including D0/D1, reset, D11/MOSI, D12/MISO, D13/SCK, AREF, XTAL1/2, +5 V, and GND; prove each connection in a flattened netlist.
2. Resolve remaining CH340C unused/control pin decisions against the exact WCH datasheet revision and the intended USB-UART mode.
3. Select the actual crystal and calculate/load the capacitors from its specified load capacitance and board parasitics.
4. Select and place USB ESD protection; decide USB shield/chassis and SBU treatment.
5. Select a PTC using its manufacturer ratings, temperature derating, inrush/fault assumptions, and a complete current budget for the MCU, CH340C, LEDs, headers, and external loads.
6. Resolve power-source/ERC issues and review every remaining ERC message without suppressing unexplained violations.
7. Create a real PCB from the approved schematic: assign/verify footprints, place components, route signals and returns, and pass an appropriately reviewed DRC.
8. Produce and review fabrication/assembly outputs (Gerbers, drill, BOM with selected manufacturer part numbers, and placement data); verify connector mechanics, crystal layout, USB routing, and assembly constraints.
9. Rebuild and verify firmware/bootloader provenance, fuse/clock settings, ISP programming, serial behavior, USB enumeration/upload, and physical board tests.

No electrical design edits were made during this archival task.
