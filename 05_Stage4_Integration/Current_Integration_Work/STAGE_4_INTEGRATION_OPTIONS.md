# Stage 4 Integration Options

## Scope and current state

This investigation made no schematic edits and did not create a partial integration. The isolated workspace contains a copied Stage 2 project, its temporary netlist, and a copied standalone Stage 3 project.

The verified Stage 2 source remains unchanged. Its SHA-256 is:

`6035DBF452AF8EDD09309CFBF15FD8D347DFBFB7512B7A299418F11762DF9852`

The current KiCad 10 desktop editor is available and can open the copied schematic. No label-placement operation was performed in this investigation, so exact endpoint attachment has not been claimed or verified.

## Supported method 1: global-label multi-sheet integration

KiCad supports global labels that connect nets anywhere in a schematic hierarchy, including across top-level and child sheets. The standalone Stage 3 sheet already uses global labels named `STG3_XTAL1`, `STG3_XTAL2`, `STG3_AREF`, `STG3_D0`–`STG3_D13`, `STG3_A0`–`STG3_A5`, `STG3_MOSI`, `STG3_MISO`, and `RESET`.

The copied Stage 2 sheet would need the same global labels placed natively at the actual U1 pin endpoints or at wires electrically attached to those pins. Existing D0/D1 UART and RESET nets must receive labels without breaking their current wires. D11/MOSI, D12/MISO, and D13/SCK must retain their shared identities.

A new root schematic can then contain two sheet symbols: the copied Stage 2 sheet and the standalone Stage 3 sheet. A flattened KiCad netlist can verify the result.

Limitations:

- The original Stage 2 file can remain byte-identical, but the copied Stage 2 child cannot remain byte-identical after labels are added.
- Labels must be attached by native GUI operations to exact endpoints; visual proximity is insufficient.
- The root sheet must reference both child files and use unique sheet-instance paths.
- A flattened netlist is mandatory to prove that every STG3 label reaches the intended U1 pin and that no unintended short was introduced.

## Supported method 2: hierarchical labels and sheet pins

KiCad also supports hierarchical labels inside a child sheet and matching hierarchical sheet pins on the parent sheet symbol. The child label name must match the parent sheet pin name. A root sheet could expose the Stage 2 and Stage 3 interfaces through explicit sheet pins.

Limitations:

- This method requires hierarchical labels inside the copied Stage 2 sheet, so the copied Stage 2 file still must be edited natively.
- It requires creating and maintaining many sheet pins in the root, increasing the chance of a pin-name or direction mismatch.
- It is more verbose than global labels for this design because the interface has more than twenty signals.
- A flattened netlist can verify it, but only after both child labels and parent pins exist and match exactly.

## Unsupported or unsafe methods

- Direct S-expression editing, kiutils, kicad-sch-api, and programmatic round-tripping of the Stage 2 schematic are excluded by the project restrictions.
- `kicad-cli sch export` can export netlists, BOMs, PDFs, and ERC reports, but its KiCad 10 help exposes no supported command for adding sheets, labels, or modifying schematic connectivity.
- Generating a replacement Stage 2 schematic would violate preservation requirements and risk losing the custom CH340C/USB circuitry.
- Merely placing a separate Stage 3 sheet beside Stage 2 without an interface is not an electrical integration; separate netlists do not prove cross-sheet connectivity.

## Can Stage 2 remain unchanged?

Yes, the original Stage 2 source can remain completely unchanged. The practical production design must use a copied Stage 2 child because the MCU interface is not already exposed with the required STG3 global labels. The copied child will differ from the source only after native GUI labels are added and then must be independently compared against the original netlist.

## Safest recommended method

Use a new root project with two child sheets and global labels:

1. Keep the verified source and all backups untouched.
2. Work on the isolated Stage 2 copy.
3. In KiCad Eeschema, add one global label at each verified Stage 2 MCU connection point, preserving existing UART, RESET, power, and shared SPI nets.
4. Export the copied Stage 2 netlist and compare every original component and original pin-to-net mapping against the verified source.
5. Add the standalone Stage 3 schematic as a second child sheet without changing its global labels.
6. Create the new root sheet and reference both children.
7. Export one flattened netlist, then verify all required U1 pins and all Stage 3 circuits from that flattened result.
8. Run ERC, BOM, and PDF exports and document all remaining violations.

Global labels are preferable here because the Stage 3 child already has them and they connect across hierarchy without requiring dozens of parent sheet pins. Hierarchical labels remain a valid alternative if the project specifically requires explicit parent interface pins.

## Precise next action

Perform a controlled native GUI proof on the copied Stage 2 sheet: add exactly one global label, `STG3_XTAL1`, to the actual U1 pin 9 endpoint, save the copy, export its netlist, and compare it with the original Stage 2 netlist. Proceed to the remaining labels only if the copied file opens, the label is electrically attached, and every original mapping is preserved. If that one-label proof fails, stop and preserve the workspace.

## References

- [KiCad 10 Schematic Editor documentation](https://docs.kicad.org/10.0/en/eeschema/eeschema.pdf): global labels connect across sheets; hierarchical labels connect to matching parent sheet pins.
- [KiCad Schematic File Format documentation](https://dev-docs.kicad.org/en/file-formats/sexpr-schematic/): sheet instances, hierarchical paths, global labels, hierarchical labels, and sheet pins.
