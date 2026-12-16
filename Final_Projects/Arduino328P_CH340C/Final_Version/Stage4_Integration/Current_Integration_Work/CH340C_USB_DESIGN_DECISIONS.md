# CH340C and USB-C Design Decision Validation

Review type: read-only. No schematic, project, ERC setting, or source export was modified.

## Reviewed evidence

- Stage 2 source: `C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_stage3_20261216-004817`
- Stage 2 netlist inspected: `Arduino328P_CH340C_Clean_CLEANUP.net`
- Stage 2 ERC inspected: `Arduino328P_CH340C_Clean_CLEANUP_ERC.rpt`
- Stage 3 source: `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage3_Standalone`
- Stage 3 standalone netlist inspected through its independent audit.

Primary references:

- [WCH CH340DS1 datasheet page](https://www.wch-ic.com/downloads/CH340DS1_PDF.html)
- [ST USBLC6-2 datasheet DS4260](https://www.st.com/resource/en/datasheet/usblc6-2.pdf)
- [USB-IF USB Type-C resources](https://www.usb.org/usbc)

The WCH datasheet page identifies the CH340 family datasheet, but the exact pin-treatment wording varies across CH340 variants and revisions. Where the exact CH340C statement could not be independently confirmed from the official PDF text, the result is marked **UNVERIFIED**.

## CH340C pin-by-pin decisions

| Pin | Symbol/netlist treatment | Datasheet/design decision | Status |
|---:|---|---|---|
| 1 GND | Connected to `/GND` | Correct; connect to a low-impedance ground return. | VERIFIED |
| 2 TXD | Connected to ATmega U1 pin 2 through `/UART_RX_NET` | Correct UART direction for CH340 TXD to MCU RXD. | VERIFIED |
| 3 RXD | Connected to ATmega U1 pin 3 through `/UART_TX_NET` | Correct UART direction for MCU TXD to CH340 RXD. | VERIFIED |
| 4 V3 | C1 100nF to GND; CH340C internal 3.3V reference/output node | Correct local decoupling arrangement for the audited 5V design. Do not load this pin externally. | VERIFIED from netlist; final datasheet wording revision check required |
| 5 UD+ | USB-C A6/B6 | Correct duplicated D+ connection. | VERIFIED |
| 6 UD− | USB-C A7/B7 | Correct duplicated D− connection. | VERIFIED |
| 7 NC | No-connect treatment | Must remain electrically unconnected. Do not tie to ground or another signal. | VERIFIED / required |
| 8 OUT# | No-connect treatment | Unused output may remain open; explicit NC marker is appropriate for ERC clarity. Exact CH340C lot/variant behavior should be confirmed before assigning any alternate function. | VERIFIED as unused; lot-specific alternate-function detail UNVERIFIED |
| 9 CTS# | Floating input in current netlist; ERC error | It is a modem-control input. The accessible official material describes modem signals but does not provide an explicit CH340C sentence proving that an unused CTS# may float. Do not claim floating is explicitly permitted. Use a datasheet-confirmed NC treatment or connect it only if hardware flow control is required. | **UNVERIFIED / design decision required** |
| 10 DSR# | No-connect treatment | Unused modem input; retain explicit NC treatment if the final CH340C datasheet confirms unused modem inputs may be left open. | Provisional, datasheet confirmation required |
| 11 RI# | No-connect treatment | Same as DSR#. | Provisional, datasheet confirmation required |
| 12 DCD# | No-connect treatment | Same as DSR#. | Provisional, datasheet confirmation required |
| 13 DTR# | C3 100nF to `/RESET` | Correct Arduino-style auto-reset coupling; preserve polarity-independent capacitor path. | VERIFIED |
| 14 RTS# | No-connect treatment | Unused output may remain open; retain explicit NC marker. Do not short it to CTS# or another modem signal. | Provisional but reasonable |
| 15 R232 | Floating input; internal pull-down reported in CH340DS1 table | The datasheet describes R232 as active-high and having an internal pull-down. For ordinary UART mode, an external ground resistor is not electrically necessary if the internal pull-down is guaranteed for the exact device. Leaving it open is functionally plausible, but the exact CH340C variant/table must be retained in the design record. | Internal pull-down supported; external grounding not required; final variant confirmation required |
| 16 VCC | Connected to `/+5V`; C2 100nF to GND | Correct local VCC bypass arrangement for 5V operation, subject to the exact CH340C supply specification. | VERIFIED from netlist |

### Conclusions for the requested CH340C decisions

- Pin 7 must remain floating and explicitly marked NC.
- Pin 8 can remain unused/open with an explicit NC marker; do not repurpose it without confirming the exact lot and datasheet revision.
- Pin 9 is the unresolved item. The present floating input causes ERC errors, and the available official material does not prove that floating CTS# is explicitly permitted. This requires a datasheet-confirmed decision before release.
- Pins 10–12 are unused and currently NC-marked; retain that treatment only after confirming the CH340C revision’s unused modem-input guidance.
- Pin 14 is an unused output and should remain open/NC; never short unused outputs together.
- Pin 15 R232 has an internal pull-down according to the CH340 datasheet table. An external ground connection is therefore not required for ordinary UART mode, but the exact CH340C revision must be confirmed.
- Pin 13 DTR# → 100nF → `/RESET` is correct and must remain.
- Pins 4 and 16 have the expected 100nF local decoupling in the audited netlist.

## Symbol electrical pin-type assessment

The custom symbol declares:

- Pin 7 as `no_connect`.
- Pins 9, 10, 11, 12, and 15 as `input`.
- Pins 8 and 14 as `output`.
- Pin 4 as `power_out` and pin 16 as `power_in`.

This is broadly useful for ERC, but it exposes the current design decision gap: an unconnected input generates both `pin_not_connected` and `pin_not_driven`. That is not evidence that the silicon requires a pull-up or pull-down; it means the schematic has not documented the unused-input treatment. Pin 15’s internal pull-down is not represented electrically in the symbol, so ERC cannot infer that leaving it open is intentional. The symbol is therefore not necessarily wrong, but the schematic must document the datasheet-based choice and use explicit NC markers only where justified.

## USB-C connector and footprint validation

The Stage 2 symbol is `Connector:USB_C_Receptacle_USB2.0_16P`, with footprint `Connector_USB:USB_C_Receptacle_HRO_TYPE-C-31-M-12`.

Independent installed-library inspection found these footprint pad names:

`A1, A4, A5, A6, A7, A8, A9, A12, B1, B4, B5, B6, B7, B8, B9, B12, SH` plus four mechanical shield pads also named `SH`.

The audited netlist proves:

| Connector pins | Current treatment |
|---|---|
| A1, A12, B1, B12 | `/GND` |
| A4, A9, B4, B9 | F1 input / USB VBUS |
| A5 | R1 5.1kΩ to GND, CC1 |
| B5 | R2 5.1kΩ to GND, CC2 |
| A6, B6 | `/USB_D+` to U2 pin 5 |
| A7, B7 | `/USB_D-` to U2 pin 6 |
| A8 | Unconnected SBU1 |
| B8 | Unconnected SBU2 |
| SH | Unconnected shield |

The duplicated VBUS, ground, D+, and D− contacts are correctly grouped. CC1 and CC2 have independent 5.1kΩ pull-downs, appropriate for a USB-C device/UFP configuration. SBU1/SBU2 are not needed for USB 2.0 UART operation, but they should have explicit documented NC treatment in the schematic. The shield currently has no defined strategy.

## Recommended shield strategy

Recommended decision for a small USB-powered board: provide an explicit optional shield-to-ground link, preferably a 0Ω link or a controlled RC/0Ω population option, with the choice documented in the schematic and assembly notes. The correct population depends on enclosure/chassis, cable environment, EMC testing, and whether signal ground or chassis ground is available.

Do not leave the shield unintentionally floating, and do not silently hard-short shield to signal ground without considering ESD return current and enclosure strategy.

## USB ESD protection requirements

The present design contains no USB ESD/TVS array. A production-oriented USB connector should normally provide a low-capacitance protection path close to the connector, with:

- D+ and D− protection capacitance compatible with USB 2.0 signal integrity.
- A defined surge return path to ground/chassis.
- VBUS protection appropriate to the board’s power architecture.
- Verified IEC 61000-4-2 ratings and clamping behavior.
- Correct package, footprint, pin numbering, and placement near J1.
- No unintended DC loading of D+/D−.

### USBLC6-2 assessment

The ST USBLC6-2 datasheet identifies it as a two-data-line USB 2.0 protection device with VBUS protection, maximum I/O-to-ground capacitance of 3.5pF, IEC 61000-4-2 level 4 claims, and SOT-666/SOT23-6L options. Its functional pin arrangement is:

| USBLC6-2 pin | Function |
|---:|---|
| 1 and 6 | I/O1 |
| 2 | GND |
| 3 and 4 | I/O2 |
| 5 | VBUS |

This makes it a technically plausible candidate for D+, D−, VBUS, and GND protection. It is **not automatically the final choice**: confirm the exact package variant, pin mapping, installed KiCad footprint, VBUS operating/transient conditions, connector-side placement, and the system-level ESD return strategy. A separate VBUS protector may still be required depending on the power/fuse architecture and fault model. The ST datasheet’s specified protection performance does not by itself prove compliance of the finished board.

## PTC selection criteria

F1 is currently labelled “PTC 500mA provisional” with a 1206 footprint. No manufacturer part or ratings were selected. Selection must use a real datasheet and include:

- Maximum operating voltage above the USB VBUS range and transients.
- Hold current at the full ambient-temperature range.
- Trip current and time-to-trip under the intended fault.
- Initial resistance and hot resistance; calculate normal voltage drop and dissipation.
- Derating versus ambient temperature and copper area.
- Interrupt/fault behavior and maximum fault current assumptions.
- 1206 footprint compatibility, pad geometry, and approved assembly process.
- USB source current budget, including CH340C, ATmega, LED, headers, external loads, startup/inrush, and any downstream 5V peripherals.

Missing information: the maximum normal board load, allowed USB voltage drop, expected external 5V load through headers, USB source/current declaration, cable condition, ambient range, and fault-current duration. Therefore the 500mA value cannot yet be justified.

## Exact recommended schematic changes — not performed

1. Preserve the existing verified CH340C core, DTR reset capacitor, V3 capacitor, VCC capacitor, USB duplicated-pin connections, and independent CC resistors.
2. Add explicit NC markers for pin 7 and the intentionally unused output/modem pins only after checking the exact CH340C datasheet revision.
3. Resolve pin 9 CTS# using a documented decision: connect to a real flow-control net, or apply a datasheet-confirmed unused-input NC treatment. Do not add an arbitrary pull resistor.
4. Record pin 15 R232 as ordinary UART mode with its datasheet-confirmed internal pull-down; add external grounding only if required by the exact silicon revision or noise/EMC analysis.
5. Add SBU1/SBU2 explicit NC treatment if confirmed unused.
6. Add an explicitly labelled USB shield strategy with optional 0Ω/RC population as appropriate to the enclosure and EMC plan.
7. Add a verified USB ESD device, potentially USBLC6-2 after package/pin/footprint and system-level suitability checks. Do not add it solely by name.
8. Select the PTC from a real manufacturer datasheet after the board current budget and fault assumptions are known.
9. Re-run ERC after decisions are implemented; inspect every remaining message without suppressing violations.

## Remaining uncertainties

- Exact CH340C datasheet revision and lot-specific behavior of pin 8.
- Whether WCH explicitly permits floating CTS# for the exact CH340C variant; not established by the accessible official text.
- Whether the installed custom symbol’s pin types exactly reflect the purchased CH340C documentation.
- Final USB shield/chassis/ground strategy.
- USB ESD protection part and placement.
- PTC manufacturer part and current budget.
- USB-C connector mechanical/shield grounding requirements in the final enclosure.

## Decision summary

The core CH340C USB/UART wiring is plausible and the audited netlist verifies the intended USB-C duplicated contacts, CC resistors, D+/D−, DTR reset coupling, and local decoupling. The design still has unresolved schematic decisions at CTS#, shield, SBU, ESD, and PTC selection. No changes were made, and this review does not authorize fabrication.
