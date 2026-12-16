# Stage 4 One-Label Native GUI Proof

## Result: FAILED — STOP CONDITION REACHED

The native KiCad GUI was available and the copied Stage 2 schematic was opened from the isolated workspace. One global label named `STG3_XTAL1` was placed during the GUI interaction at the visible U1 XTAL1/PB6 pin 9 endpoint. No other label or circuit edit was attempted.

The label did not persist through save/reopen and was not present in the exported netlist. The required proof therefore failed, and no further integration was attempted.

## Files

Copied schematic:

`C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage4_Integration_Work\Arduino328P_CH340C_Clean.kicad_sch`

Original comparison source:

`C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Recovery_Work\Arduino328P_CH340C_Clean.kicad_sch`

Copied netlist:

`C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage4_Integration_Work\Stage2_copied_one_label.net`

Original netlist:

`C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage4_Integration_Work\Stage2_original.net`

Both netlist exports completed with exit code 0.

## Failure evidence

1. During editing, the GUI displayed `STG3_XTAL1` at the U1 pin 9 area.
2. After save and close/reopen, the copied schematic had the same SHA-256 and size as the original copied source before the attempted edit:

   - Copied schematic: `6035DBF452AF8EDD09309CFBF15FD8D347DFBFB7512B7A299418F11762DF9852`, 59898 bytes.
   - Original Stage 2 schematic: `6035DBF452AF8EDD09309CFBF15FD8D347DFBFB7512B7A299418F11762DF9852`, 59898 bytes.

3. The copied netlist contains no `STG3_XTAL1` net.
4. U1 pin 9 remains on:

   `unconnected-(U1-XTAL1{slash}PB6-Pad9)`

5. The copied netlist contains no other MCU pin assigned to `STG3_XTAL1`.
6. No other label, component, wire, or circuit edit was attempted.

## Netlist hashes

- `Stage2_copied_one_label.net`: 34988 bytes, SHA-256 `459F2C2D872FD8B9304C6F2844F1670076A9FFF4E1596E6BA8C430948D11C61F`.
- `Stage2_original.net`: 34978 bytes, SHA-256 `735E14BF011467EC163B09F92C7C9F65D048E41E4DA0C2CA0612F6F86EB30611`.

The only observed netlist differences are the source path and export timestamp metadata; the copied and original electrical component/net records remain equivalent for this test. The copied netlist still has the unchanged Stage 2 references and mappings.

## Conclusion

The one-label native GUI proof did not establish a saved electrical attachment. Per the stop conditions, the process stopped without adding more labels, creating a root sheet, integrating Stage 3, running PCB work, or modifying the original source/backups.
