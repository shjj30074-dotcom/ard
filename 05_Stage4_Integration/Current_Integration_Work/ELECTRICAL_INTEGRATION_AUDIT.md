# Electrical Integration Audit

Date: 2026-12-16

## Scope

Read-only audit of the current Stage 2 schematic and the verified standalone Stage 3 schematic. No schematic, project, backup, or source file was edited in this audit. Visual routing work was not performed.

## Fresh command results

KiCad CLI: `C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\bin\kicad-cli.exe`

- Stage 2 netlist: `ELECTRICAL_AUDIT_STAGE2.net`, export succeeded (exit 0), 35,179 bytes.
- Stage 3 netlist: `ELECTRICAL_AUDIT_STAGE3.net`, export succeeded (exit 0), 30,167 bytes.
- Stage 2 BOM: `ELECTRICAL_AUDIT_STAGE2_BOM.csv`, export succeeded (exit 0), 841 bytes.
- Stage 2 ERC: `ELECTRICAL_AUDIT_STAGE2_ERC.rpt`, 41 messages: 30 errors and 11 warnings.
- Stage 3 standalone audit: 0 errors and 23 warnings (intentional isolated-label warnings), as documented in `Stage3_Standalone/STAGE_3_STANDALONE_REPORT.md`.

Current schematic SHA-256 values:

- Stage 2 `Arduino328P_CH340C_Clean.kicad_sch`: `029F4D56DC34830102F18C9974A2B0F659AA6C052CAAE64B47841A4E39E310BC`.
- Stage 3 standalone `Stage3_Standalone/Arduino328P_CH340C_Stage3_Standalone.kicad_sch`: `36255D3024164D0D6BE7CB9A16E50D0F299A671CE5515B2C30D0AD797F93A072`.

## Stage 2 netlist findings

Verified present:

- UART crossover: U2 pin 2 TXD and U1 pin 2 PD0 share `/UART_RX_NET`; U2 pin 3 RXD and U1 pin 3 PD1 share `/UART_TX_NET`.
- USB D−: J1 A7/B7 and U2 pin 6 share `/USB_D-`.
- USB VBUS: J1 A4/A9/B4/B9 share the fuse input net with F1 pin 1.
- CC1 and CC2 are separate nets, each connected to its own resistor (R1 and R2 respectively).
- U2 pin 13 DTR# is connected to C3 pin 1; the other C3 side is the reset net.
- U2 pin 4 V3 is connected to C1 pin 1.

Required connections not present or incorrect:

- USB D+: U2 pin 5 is on `/USB_D+`, but J1 A6 and B6 are separate unconnected nets. This is a real missing connection.
- U1 pin 21 AREF is unconnected; no AREF capacitor exists in Stage 2.
- U1 pins 9 and 10 XTAL1/XTAL2 are unconnected; no crystal or load capacitors exist in Stage 2.
- U1 PB0–PB5, PC0–PC5, and PD2–PD7 are unconnected; no Stage 3 GPIO headers, ISP header, or D13 LED are integrated.
- U1 VCC pin 7 and GND pin 8 are reported not power-driven; the required decoupling/power declarations are not present in the current Stage 2 netlist/ERC state.
- USB-C shield is on an unconnected net. No documented optional shield-to-ground link is present.
- No USB D+/D− ESD device is present.

## Stage 3 standalone findings

The standalone sheet independently proves the following in its own netlist: 16 MHz crystal and separate XTAL1/XTAL2 nets; AREF-to-GND capacitor; 100 nF decoupling and 10 uF bulk capacitor; D13 resistor/LED; ISP mapping; D0–D13 and A0–A5 header nets. It is not electrically connected to the Stage 2 sheet. References overlap with Stage 2 (for example C1–C3, J1, and R1), so direct file merging would create conflicts.

## Safety review

- USB ESD: locally verified candidate is ST USBLC6-2SC6 with the documented 1/6 I/O1, 3/4 I/O2, 2 GND, 5 VBUS mapping and a local SOT-23-6 footprint. It was not integrated because the existing USB data wiring requires endpoint-safe GUI editing and the current D+ connection is already missing.
- Shield: grounding strategy remains unresolved; do not hard-connect the shield without confirming connector/footprint mapping and the intended optional link.
- PTC: F1 remains provisional. Hold/trip current, resistance, voltage rating, USB load budget, header load, and temperature derating have not been established.
- Crystal: Stage 3 uses 22 pF capacitors, but final value must be checked against the selected crystal's load-capacitance specification and stray capacitance.
- CH340C: current unused-pin treatment is represented in the netlist; pin 13 DTR# is correctly used. No external crystal is required. Pin 15 R232 remains open.

## Integration status and blocker

Stage 3 has not been integrated into Stage 2. Safe integration requires native KiCad GUI placement and wiring with unique references, followed by endpoint-level netlist verification. The available GUI workflow cannot safely perform the required multi-section integration without risking duplicate USB-C contacts, existing UART/reset connectivity, or net merging; programmatic schematic round-tripping is prohibited for this workspace. Therefore no partial electrical edits were made.

## Final assessment

**NOT READY.** The current Stage 2 schematic has a confirmed missing USB D+ connection and lacks the required Stage 3 clock, AREF, ISP, LED, GPIO, and decoupling circuitry. ERC has 30 errors and 11 warnings. No PCB work or manufacturing output should proceed.

## Files not modified

The Stage 2 schematic, Stage 3 schematic, project files, original sources, backups, and existing netlists were not modified. Only the fresh audit exports and this report were created/updated.
