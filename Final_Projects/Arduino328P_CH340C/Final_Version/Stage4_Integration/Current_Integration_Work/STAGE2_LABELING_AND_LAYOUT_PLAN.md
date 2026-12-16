# Stage 2 Labeling and Professional Layout Plan

Status: **READ-ONLY PLAN — NO SCHEMATIC EDITS MADE**

Workspace: `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage4_Integration_Work`

Target: `Arduino328P_CH340C_Clean.kicad_sch`

## Baseline inspected

- Baseline schematic SHA-256: `604C5CFA10CD11D9169F4A6B141C1D443879D426A8F05C3B4B2B25943BE5AED9`
- Baseline netlist: `Stage2_ROUTING_BASELINE.net`
- Netlist export: successful, 34,999 bytes
- Current ERC baseline: 28 errors, 10 warnings
- Stage 3 standalone schematic was not edited.

The attached images were used only as visual references for grouping, spacing, and readability. Their electrical designs were not copied.

## Proposed layout concept

```text
+-----------------------------------------------------------------------+
| USB-C + CC + VBUS/PTC       CH340C / USB-UART       ATmega328P         |
| J1  R1 R2 F1 C              U2 C1 C2                U1 central          |
|                                                                        |
| RESET / DTR             XTAL1/XTAL2 + crystal       POWER / decoupling |
| SW1 R3 C3               short local wiring           +5V/GND labels     |
|                                                                        |
| ISP header              D13/LED area                GPIO / analog headers|
+-----------------------------------------------------------------------+
```

The actual implementation should use the existing symbols and references, repositioning only when necessary. The ATmega328P should be the visual center. J1 and U2 should be grouped on the left; reset and crystal should sit close to the corresponding U1 pins; ISP and GPIO headers should be placed near the MCU-side signals rather than across the USB area.

## Grouping plan

### USB-C and USB-UART

- Keep J1 at the left edge.
- Keep R1/R2 immediately beside CC1/CC2, with one short horizontal run per resistor to GND.
- Keep F1 directly in the VBUS-to-+5V path above or beside J1.
- Place U2 to the right of J1, oriented so D+/D− and UART wires leave on the appropriate sides.
- Route USB D+ and USB D− as separate, parallel, orthogonal paths. Do not cross them.
- Keep U2 C1 (V3) and C2 (VCC) below or beside U2 with short ground returns.

### ATmega328P

- Keep U1 central and sufficiently separated from U2 to avoid the present diagonal fan-out.
- Route only the existing UART and RESET connections directly between groups.
- Do not use global labels for same-sheet connections.
- Preserve the existing local labels and net names exactly.

### Reset

- Place R3, SW1, and C3 in one compact block immediately left of U1 RESET.
- Preserve the two distinct sides of C3: DTR# on one side and RESET on the other.
- Use short horizontal/vertical wires; do not join both capacitor terminals.

### Crystal and power

- The present Stage 2 root does not contain a crystal block or the later Stage 3 decoupling/ISP/header circuitry. This plan does not add them.
- If a future approved Stage 3 integration occurs, place the crystal directly beside U1 pins 9/10 and keep each load capacitor on its own crystal node to GND.
- Keep +5V and GND labels near supply pins, with power symbols or short local stubs rather than long diagonal runs.

## Label strategy

The target is a single-sheet schematic. Use local labels for same-sheet connections and retain existing names. Hierarchical labels are not needed unless a root/child-sheet structure is later approved. Global labels should not be added merely to improve appearance.

| Existing net | Intended use | Proposed label treatment |
|---|---|---|
| `UART_RX_NET` | U2 TXD to U1 PD0/RXD | Keep one local label on the existing net; do not rename |
| `UART_TX_NET` | U2 RXD to U1 PD1/TXD | Keep one local label on the existing net; do not rename |
| `USB_D+` | J1 A6/B6 to U2 UD+ | Keep one local label; keep D+ separate from D− |
| `USB_D-` | J1 A7/B7 to U2 UD− | Keep one local label; keep D− separate from D+ |
| `RESET` | U1 RESET / R3 / SW1 / C3 side | Keep local label on the RESET net only |
| `+5V` | Protected supply and IC supply | Keep existing +5V labels; do not merge with USB data or GND |
| `GND` | Common return | Keep existing GND labels and symbols |

No new global labels, hierarchical labels, or net names are proposed.

## Exact existing pin-to-net mapping to preserve

| Function | Existing pins/nodes |
|---|---|
| CH340C ground | U2 pin 1 → GND |
| UART crossover | U2 pin 2 TXD → U1 pin 2 PD0/RXD; U2 pin 3 RXD → U1 pin 3 PD1/TXD |
| CH340C V3 | U2 pin 4 → C1 100nF → GND |
| USB data | J1 A6/B6 → `USB_D+` → U2 pin 5 UD+; J1 A7/B7 → `USB_D-` → U2 pin 6 UD− |
| CH340C reset control | U2 pin 13 DTR# → C3 100nF → U1 pin 1 RESET |
| CH340C supply | U2 pin 16 → +5V and C2 100nF → GND |
| USB power | J1 VBUS → F1 → +5V |
| USB CC | J1 A5 CC1 → R1 5.1k → GND; J1 B5 CC2 → R2 5.1k → GND |
| Reset pull-up | +5V → R3 10k → U1 RESET |
| Reset switch | U1 RESET → SW1 → GND |
| USB unused pins | J1 SBU1/SBU2 remain unconnected; shield remains unconnected pending approved strategy |
| CH340C unused pins | Pins 7, 8, 10, 11, 12, 14 remain unused/NC treatment; pin 15 R232 remains electrically open |

## Areas requiring cleanup in a future approved edit

1. J1-to-U2 D+/D− fan-out: replace long diagonals with short orthogonal routes, preserving each data net.
2. U2-to-U1 UART: route the two UART nets as separate horizontal paths; preserve the crossover semantics.
3. U2-to-U1 RESET: route C3 to RESET without joining both capacitor terminals.
4. U1 supply fan-out: use short vertical stubs for VCC/AVCC/GND rather than long diagonals.
5. Move text/reference fields away from wires after wiring is stable.

## Electrical risks

- A visually clean crossing can still be electrically connected if a junction or endpoint is accidentally created.
- Moving a symbol in KiCad can drag wires; every moved symbol must be followed by netlist comparison.
- Replacing direct wires with labels can accidentally create multi-wire label warnings or unintended same-name nets.
- The current schematic still has ERC violations; visual cleanup must not hide them.
- USB shield grounding and USB ESD protection remain engineering decisions, not layout-only changes.

## Recommended implementation sequence after approval

1. Save the current baseline netlist and hash.
2. Move only one functional group at a time in KiCad GUI.
3. Route one net at a time with 90-degree segments.
4. Save, reopen, export netlist, and compare component pin-to-net mappings.
5. Continue only when the comparison shows no electrical change.
6. Run ERC and preserve all remaining violations in the report.
7. Capture full-sheet and close-up screenshots after the final verified edit.

## Approval gate

No schematic changes were made. This plan requires review and approval before any native GUI routing or component movement is attempted.
