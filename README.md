# Arduino328P + CH340C project archive

This repository preserves the recovered design sources, earlier versions, test artifacts, firmware, and engineering reviews for an intended USB-C Arduino-compatible ATmega328P board. It is an engineering archive, **not** a manufacturing release.

## Intended hardware

- **ATmega328P-PU:** the 5 V, DIP-28 microcontroller. The recovered Stage 3 design exposes digital and analog headers, an ISP header, reset, and an external 16 MHz crystal.
- **CH340C:** the USB-to-UART bridge. Its TXD/RXD connect to the MCU UART; DTR# is intended to couple through a capacitor to reset. The device's V3 and VCC bypass capacitors are present in the Stage 2 work.
- **USB-C:** USB 2.0 data pairs connect to the CH340C. The intended device-side CC1/CC2 termination is one 5.1 kOhm pull-down per line. VBUS feeds a provisional 500 mA PTC and then the +5 V rail.
- **Clock and reset:** the Stage 3 sheet has a 16 MHz crystal with two 22 pF capacitors, plus the reset/ISP interfaces. No crystal manufacturer part or load-capacitance calculation is in the archive.
- **Programming and I/O:** the Stage 3 sheet has a 2x3 ISP connector, digital D0-D13 headers, analog A0-A5 headers, and a +5 V/GND header.
- **Power and protection:** USB VBUS is the intended input. The PTC value is provisional; a USB ESD array is not fitted in the reviewed Stage 4 design. Shield/SBU handling and the board's load budget remain open decisions.

These are descriptions of documented intent and the recovered files, not certification that the complete circuit is electrically correct.

## Open the projects

Use KiCad 10.x (the collected reports identify KiCad 10.0.9). Start with:

- Latest integration workspace: [`05_Stage4_Integration/Current_Integration_Work/Arduino328P_CH340C_Clean.kicad_pro`](05_Stage4_Integration/Current_Integration_Work/Arduino328P_CH340C_Clean.kicad_pro)
- Recovered Stage 2 project: [`03_Stage2/Recovered_Stage2`](03_Stage2/Recovered_Stage2)
- Standalone Stage 3 project: [`04_Stage3_Standalone/Authoritative_Standalone`](04_Stage3_Standalone/Authoritative_Standalone)
- Legacy/native seed and SimulIDE records: [`01_Original_Design/Recovered_SimulIDE_Project`](01_Original_Design/Recovered_SimulIDE_Project)

The Stage 4 schematic refers to its Stage 3 child through a sibling-relative path. The sibling directory [`05_Stage4_Integration/Arduino328P_CH340C_Stage3_Standalone`](05_Stage4_Integration/Arduino328P_CH340C_Stage3_Standalone) is intentionally retained at that location so the reference resolves in this archive. The embedded copy under the Stage 4 workspace is also preserved as found.

## Archive layout

- `01_Original_Design/` — downloaded legacy/native source, SimulIDE project, reports, and review package.
- `02_Stage1_Evidence/` — Stage 1-named exports; no independent Stage 1 schematic/project was found.
- `03_Stage2/` — recovered Stage 2 project and independent audit results.
- `04_Stage3_Standalone/` — standalone interface schematic and audit.
- `05_Stage4_Integration/` — current and earlier Stage 4 work, plus the relative-path sibling source.
- `07_PCB/` — Stage 3 work folder containing the only project-named PCB file.
- `08_Arduino_Firmware/` — recovered smoke-test sketch and named HEX artifacts.
- `09_Custom_Libraries/` — convenience mirrors of the project-specific symbol library and symbol-library tables. The stage projects also retain their own local copies.
- `14_Backups_and_History/` — timestamped backups, alternate recovery workspaces, round-trip/API/integration tests, and their outputs.

The downloaded original-design source includes its accompanying license at [`01_Original_Design/Source_License/LICENSE.txt`](01_Original_Design/Source_License/LICENSE.txt). The pre-existing repository copy is also retained under `KiCad-Arduino-Boards-main/`.

Folders for a final schematic, manufacturing outputs, datasheets, and firmware libraries are not created because no such finalized assets were found. BOMs, ERC/DRC reports, netlists, PDFs, and engineering notes remain beside their source snapshots.

## Firmware and tests

The only Arduino source found is [`08_Arduino_Firmware/Recovered_SimulIDE_Source/Arduino328P_CH340C.ino`](08_Arduino_Firmware/Recovered_SimulIDE_Source/Arduino328P_CH340C.ino). It is a smoke test: blink the built-in LED, print `BOOT_OK` at 115200 baud, and print `RX_OK` after receiving a byte. It is not complete board firmware.

Three named HEX files are preserved. `Arduino328P_CH340C.with_bootloader.hex` and `Optiboot_existing_artifact.hex` are byte-identical. Existing notes report an initial build failure followed by a later successful Arduino CLI compile, but they do not prove that the retained root-level HEX files were built from this sketch. The `.simu` file still points to an absolute Downloads path under `build/Arduino328P_CH340C.hex`; that path is not valid in this archive, and the regenerable `build/` outputs are not included. SimulIDE execution, LED transitions, UART responses, USB enumeration, and hardware upload are not verified. The bundled Arduino CLI executable is not included.

## Current engineering state

The Stage 4 schematic parses and exports a netlist in this archive, but the latest fresh ERC still reports **29 errors and 33 warnings**. Stage 3 is a standalone interface sheet with **0 errors and 23 isolated-interface warnings**; the MCU net mapping is not fully proven. Stage 2 reports **30 errors and 7 warnings**.

A `.kicad_pcb` file exists, but it is only a 79-byte KiCad header. Fresh DRC reports one `invalid_outline` violation because there are no `Edge.Cuts` edges, and no pads/footprints. There are no Gerber, drill, or pick-and-place files. The board is not ready to manufacture or assemble.

See [`PROJECT_STATUS.md`](PROJECT_STATUS.md) for verified evidence and the engineering work still required. [`PROJECT_MANIFEST.md`](PROJECT_MANIFEST.md) maps archived files to original paths and SHA-256 hashes; [`CHANGELOG.md`](CHANGELOG.md) summarizes the recovered stages.

## Preservation and validation

The archive copies files without editing the original electrical design. Every copied file was SHA-256 checked against its source. `.gitattributes` disables line-ending rewriting so the archived source bytes and manifest hashes remain intact in Git. KiCad local preferences, locks, caches, empty local-history scaffolding, and regenerable build outputs were excluded; meaningful timestamped source backups and design/test outputs were retained. Existing repository content and commit history were left intact.

## Curated final projects and backups

The latest available Stage 4 integration snapshot, Stage 2/Stage 3 previous projects, named backups, and required project libraries are also grouped under [`Final_Projects/Arduino328P_CH340C`](Final_Projects/Arduino328P_CH340C). “Final” identifies the newest recoverable integration snapshot only; it is **not** an electrical sign-off or manufacturing release. See the [selection and validation notes](Final_Projects/Arduino328P_CH340C/Documentation/PROJECT_SELECTION.md) and its SHA-256 [file manifest](Final_Projects/Arduino328P_CH340C/Documentation/MANIFEST.csv).
