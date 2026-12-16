# Curated KiCad project set

This folder is a curated copy of the latest available project work, earlier Stage 2/Stage 3 projects, and named project backups. It does not replace the broader evidence archive in the repository root.

## What is selected

- **Latest integration snapshot:** `Final_Version/Stage4_Integration/Current_Integration_Work/Arduino328P_CH340C_Clean.kicad_pro` and its matching `.kicad_sch`. Source: `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage4_Integration_Work`.
- **Required Stage 4 sheet dependency:** `Final_Version/Stage4_Integration/Arduino328P_CH340C_Stage3_Standalone/`. The Stage 4 root schematic uses the relative sheet path `../Arduino328P_CH340C_Stage3_Standalone/Arduino328P_CH340C_Stage3_Standalone.kicad_sch`; that path resolves in this package. The project-local `sym-lib-table` also resolves to the included `Arduino328P_CH340C_Custom.kicad_sym`.
- **Previous Stage 2 project:** `Previous_Stages/Stage2/Arduino328P_CH340C_Clean_backup_stage3_20261216-004817/`, sourced from the named backup under `C:\Users\Ahmed\Desktop`.
- **Previous Stage 3 standalone project:** `Previous_Stages/Stage3_Standalone/Arduino328P_CH340C_Stage3_Standalone/`, sourced from `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage3_Standalone`.
- **Backups:** the named Stage 2 backup/clean snapshots, Stage 3 work/recovery snapshots, the original Stage 2 backup location, and the nine explicitly named Stage 4 schematic safety snapshots are retained under `Backups/`.
- **Libraries:** project-specific symbol libraries and project library tables are mirrored under `Libraries/` and are also kept beside the projects that use them.
- **Documentation:** stage reports, review reports, netlists, BOMs, ERC reports, and schematic PDFs are included with the applicable project snapshots. `MANIFEST.csv` records the source path, destination path, size, and SHA-256 for each packaged file, except itself.

## Engineering qualification

“Final_Version” means the newest recoverable integration snapshot, not an approved or manufacturing-ready design. The Stage 4 integration report says integration is blocked; its fresh ERC reports 29 errors and 33 warnings. The Stage 2 and standalone Stage 3 projects remain separate historical stages. No complete routed PCB was found: the only included `.kicad_pcb` is a 79-byte header-only backup with no board outline or layout. Gerbers, drill files, and manufacturing readiness were not verified.

The archive copies preserve the source bytes; no electrical connections or design content were changed. Per-user KiCad preferences (`.kicad_prl`), lock files, caches, local-history scaffolding, transient editor files, test-only workspaces, and unrelated generated command logs were not copied into this curated set. The unfiltered recovery archive remains available in the repository's `03_Stage2`, `04_Stage3_Standalone`, `05_Stage4_Integration`, and `14_Backups_and_History` folders.

## Layout

- `Final_Version/Stage4_Integration/` — latest Stage 4 integration snapshot and its required relative-path Stage 3 sheet.
- `Previous_Stages/Stage2/` — recovered Stage 2 source.
- `Previous_Stages/Stage3_Standalone/` — standalone Stage 3 source.
- `Backups/Stage2_Backups/` — six named Stage 2 backup/recovery snapshots.
- `Backups/Stage3_Backups/` — four named Stage 3 work/recovery snapshots.
- `Backups/Stage4_Schematic_Snapshots/` — named pre-review/pre-integration and execution diagnostic schematic copies.
- `Backups/Original_Source_Backup_Stage2/` — copy of the named Stage 2 source backup from regular Desktop.
- `Libraries/` — convenience library/table mirrors; project-local copies remain in place.
