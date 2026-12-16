# Recovered project history

This is a recovery/archive chronology, not a claim that the listed stages passed engineering sign-off.

## 2026-12-15 — Original and prototype material

- The downloaded project tree contains a legacy Eeschema schematic, an older native KiCad seed, a SimulIDE circuit, wiring/pin maps, a purchase list, a smoke-test sketch, and firmware HEX artifacts.
- The legacy/native validation notes record an incomplete or unresolved import and mark the design not ready. The original project notes describe the intended ATmega328P-PU / CH340C / USB-C wiring, but those notes do not prove the legacy schematic was electrically complete.
- Firmware notes record an initial Arduino CLI invocation that could not start because the toolchain was unavailable. A later simulation report claims a successful CLI compile using Arduino CLI 1.6.0 and AVR core 1.8.8 (2,052 bytes program, 188 bytes RAM), while simulation behavior and hardware upload remained unverified.
- The GitHub repository received an earlier native review snapshot. Its reports describe a seed design and list unresolved validation issues.

## 2026-12-16 — Stage 2 recovery

- The recovery report selected the timestamped `Clean_backup_stage3_20261216-004817` schematic as the complete Stage 2 source. Its reported SHA-256 is `6035DBF452AF8EDD09309CFBF15FD8D347DFBFB7512B7A299418F11762DF9852`.
- Stage 2 exports and an independent audit were preserved. The audit verdict is FAIL: 30 ERC errors and 7 warnings, despite a useful USB/UART/reset foundation.
- The requested backup path was absent under OneDrive Desktop; the same named backup was found under the regular Desktop and is preserved here.

## 2026-12-16 — Stage 3 standalone

- A separate Stage 3 interface sheet and generator were recovered with digital/analog headers, ISP, crystal, AREF/decoupling, and a D13 LED.
- The standalone report and independent audit record 14 unique references, 0 ERC errors, and 23 isolated external-interface warnings. Stage 3 was not connected to the Stage 2 MCU in this standalone project.

## 2026-12-16 — Stage 4 integration and review

- A Stage 4 workspace combined the Stage 2 root project with a hierarchical Stage 3 sheet reference. The integration report states that the required endpoint-by-endpoint MCU mapping was not completed; the child-sheet reference alone does not establish electrical integration.
- Stage 3 review and Stage 4 power/ESD reports record 62 ERC violations (29 errors, 33 warnings), no schematic edits in those reviews, a provisional PTC, and unresolved ESD/shield/unused-pin decisions.
- One `.kicad_pcb` shell was found in Stage 3 work. It contains only the KiCad header and no board outline or layout; no Gerbers or drill files were found.

## 2026-12-16 — Archive consolidation

- Relevant Desktop, OneDrive Desktop, and project-specific Downloads locations were inventoried. Earlier backups, alternate recovery workspaces, exports, reports, simulation artifacts, firmware, and custom symbols were retained in named folders.
- The Stage 4 sibling-relative Stage 3 file reference was preserved in the archive directory structure; KiCad 10.0.9 netlist export then succeeded.
- Every copied file was SHA-256 checked against its source. No original electrical-design file was modified. Generated repository documentation describes evidence and remaining work without treating copied exports as electrical sign-off.

## 2026-12-16 — Curated KiCad project and backup set

- Added a purpose-organized package containing the latest available Stage 4 integration snapshot, the recovered Stage 2 and standalone Stage 3 projects, ten named stage/history snapshots, and nine Stage 4 schematic safety copies.
- Preserved the Stage 4 relative sheet and custom-symbol library references. Stage 4 remains blocked and not manufacturing-ready; the only PCB in the curated backups is a 79-byte header-only shell.
- Added source-path/SHA-256 manifest rows for every package file. Project and backup bytes were verified against their local sources; no circuit design content was edited.
