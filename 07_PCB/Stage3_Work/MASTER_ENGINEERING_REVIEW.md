# Arduino328P + CH340C Master Engineering Review

Review type: strict read-only engineering review. No schematic, export, project, or backup file was modified.

## Final readiness verdict

**NOT READY FOR FABRICATION.**

The Stage 2 USB-UART-reset core is substantially present, but its audited verdict is FAIL: required MCU I/O, clock, AREF, USB shield/SBU treatment, CH340C unused-input treatment, and protection decisions remain unresolved. Stage 3 is a valid standalone interface sheet with correct local topology, but it is not electrically integrated with the MCU. The combined design therefore cannot be claimed electrically complete or manufacturing-ready.

## Evidence reviewed

### Stage 2

- Source: `C:\Users\Ahmed\Desktop\Arduino328P_CH340C_Clean_backup_stage3_20261216-004817`
- Audited schematic SHA-256: `6035DBF452AF8EDD09309CFBF15FD8D347DFBFB7512B7A299418F11762DF9852`
- Audit: `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Recovery_Work\STAGE_2_INDEPENDENT_AUDIT.md`
- Audit verdict: FAIL; 30 ERC errors and 7 warnings.

### Stage 3

- Source: `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage3_Standalone`
- Audited schematic SHA-256: `36255D3024164D0D6BE7CB9A16E50D0F299A671CE5515B2C30D0AD797F93A072`
- Audit: `C:\Users\Ahmed\OneDrive\Desktop\Arduino328P_CH340C_Stage3_Standalone\Stage3_Independent_Audit_Results\STAGE_3_INDEPENDENT_AUDIT.md`
- Audit verdict: PASS WITH ISSUES; 14 references, 0 ERC errors, 23 isolated-interface-label warnings.

The Stage 2 and Stage 3 netlists are separate. Similar names do not create connectivity.

## Datasheet basis and verification status

| Device/topic | Source | Status |
|---|---|---|
| ATmega328P pinout and functions | [Microchip ATmega328P datasheet](https://ww1.microchip.com/downloads/en/DeviceDoc/Atmel-7810-Automotive-Microcontrollers-ATmega328P_Datasheet.pdf) | VERIFIED for DIP-28 mapping against the official device pinout family; package-specific pin table must be retained with the design record |
| ATmega supply/AREF/clock behavior | Microchip datasheet above | VERIFIED at functional level; final capacitor placement/value remains a design decision |
| CH340C pinout and unused pins | [WCH CH340 datasheet page](https://www.wch-ic.com/downloads/CH340DS1_PDF.html) and prior Stage 2 audit | Pin mapping is supported by the prior audit; exact unused-pin electrical treatment is **UNVERIFIED in this review** because the downloadable PDF content was not independently extracted here |
| USB Type-C behavior | [USB-IF USB Type-C resources](https://www.usb.org/usbc) | Connector/CC design requirements are applicable; exact compliance depends on the selected connector and implementation |
| Crystal load capacitance | No manufacturer part selected | **UNVERIFIED**; cannot validate 22pF without crystal CL, tolerance, ESR/drive-level data, and parasitic estimate |
| PTC and ESD parts | No selected manufacturer parts/data sheets | **UNVERIFIED** |

## ATmega328P-PU pin assignment review

The expected Arduino DIP-28 mapping is consistent with the audited Stage 2 symbol and the official ATmega328P family pin functions:

| DIP pin | Function | Arduino signal |
|---:|---|---|
| 1 | PC6/RESET | RESET |
| 2 | PD0/RXD | D0 |
| 3 | PD1/TXD | D1 |
| 4 | PD2/INT0 | D2 |
| 5 | PD3/INT1 | D3 |
| 6 | PD4/T0/XCK | D4 |
| 7 | VCC | +5V |
| 8 | GND | GND |
| 9 | PB6/XTAL1 | XTAL1 |
| 10 | PB7/XTAL2 | XTAL2 |
| 11 | PD5 | D5 |
| 12 | PD6 | D6 |
| 13 | PD7 | D7 |
| 14 | PB0 | D8 |
| 15 | PB1 | D9 |
| 16 | PB2/SS | D10 |
| 17 | PB3/MOSI | D11/MOSI |
| 18 | PB4/MISO | D12/MISO |
| 19 | PB5/SCK | D13/SCK |
| 20 | AVCC | +5V, locally decoupled |
| 21 | AREF | AREF capacitor node |
| 22 | GND | GND |
| 23 | PC0/ADC0 | A0 |
| 24 | PC1/ADC1 | A1 |
| 25 | PC2/ADC2 | A2 |
| 26 | PC3/ADC3 | A3 |
| 27 | PC4/ADC4/SDA | A4 |
| 28 | PC5/ADC5/SCL | A5 |

Stage 2 contains U1, but pins 4–6, 9–13, 14–19, 21, and 23–28 are unconnected in the audited netlist. Stage 3 supplies corresponding interface circuitry, but no integration has been proven.

## CH340C review

The prior Stage 2 audit reports the SOP-16 mapping as: pin 1 GND, 2 TXD, 3 RXD, 4 V3, 5 UD+, 6 UD−, 7 NC, 8 OUT#/DTR# alternate, 9 CTS#, 10 DSR#, 11 RI#, 12 DCD#, 13 DTR#, 14 RTS#, 15 R232, 16 VCC. Stage 2 correctly connects the core USB/UART pins and DTR# reset coupling.

Genuine concerns:

- Pins 9 CTS# and 15 R232 are unconnected without explicit NC treatment and were ERC errors.
- Pins 8 and 14 are intentionally unused according to the prior audit, but the exact CH340C datasheet treatment must be confirmed before release.
- Pin 7 and pins 10–12 have NC treatment in the audited schematic.
- Do not short unused modem-control signals together.
- The Stage 2 audit’s pin mapping is evidence, but the exact unused-pin recommendation remains **UNVERIFIED** until checked against the WCH datasheet revision for the purchased CH340C.

## USB-C and power review

Verified from the Stage 2 audit:

- All duplicated VBUS pins reach F1, then +5V.
- CC1 and CC2 each have independent 5.1kΩ pull-downs to GND.
- D+ duplicated pins reach CH340C pin 5; D− duplicated pins reach pin 6.
- SBU1/SBU2 are unused and currently unhandled by explicit NC markers.
- Shield is unconnected; no intentional shield-to-ground strategy is documented.
- No USB ESD/TVS protection is present in the audited inventory.
- F1 is labelled 500mA provisional, but hold current, trip current, voltage, temperature derating, inrush behavior, and USB source limits are not documented.

Required decisions before release:

1. Select a USB 2.0 low/full-speed ESD array with verified capacitance, working voltage, package, and D+/D− suitability; place it close to J1.
2. Decide and document shield strategy: chassis/ground coupling, direct ground, or an intentional RC/0Ω option. Verify creepage, EMC intent, and assembly population choice.
3. Mark truly unused SBU and CH340C pins according to the actual symbol/datasheet treatment.
4. Select and justify the PTC from its datasheet and USB power budget.

## Crystal review

Stage 3 locally proves:

- Y1 pin 1 and C1 pin 1 on `STG3_XTAL1`.
- Y1 pin 2 and C2 pin 1 on `STG3_XTAL2`.
- C1.2 and C2.2 on GND.
- XTAL1 and XTAL2 are not shorted.

The eventual integrated design must connect these nets to U1 pins 9 and 10. The generic 16MHz value is insufficient for final capacitor selection. Required crystal data: specified load capacitance CL, frequency tolerance, stability, ESR, drive level, operating temperature, package, and recommended layout. The effective capacitor relationship must include PCB and MCU pin parasitics; two fixed 22pF capacitors are not automatically correct.

## AREF, AVCC, reset, and decoupling

- Stage 3 provides C3 100nF from `STG3_AREF` to GND and does not connect AREF directly to +5V. It must connect to U1 pin 21 in the integrated schematic.
- Stage 2 already powers U1 VCC/AVCC from +5V, but its power ERC treatment is incomplete.
- Stage 3 provides C4/C5 100nF and C6 10uF between +5V and GND; placement next to U1 VCC/AVCC and a short return path must be enforced in PCB layout.
- Stage 2 reset topology is verified: CH340C DTR# → C3 → `/RESET`, with R3 pull-up and SW1 to GND.
- Stage 3 uses `RESET`, while Stage 2 uses `/RESET`; this is a naming conflict requiring explicit integration, not assumption.

## ISP and LED review

Stage 3 J1 is locally verified:

| ISP pin | Stage 3 net | Required integrated MCU relationship |
|---:|---|---|
| 1 | STG3_MISO | U1 pin 18 |
| 2 | +5V | U1 supply |
| 3 | STG3_D13 | U1 pin 19/SCK |
| 4 | STG3_MOSI | U1 pin 17 |
| 5 | RESET | U1 pin 1 |
| 6 | GND | U1 ground |

D13 is locally verified as `STG3_D13` → R1 1k → LED anode, LED cathode → GND. Its resistor value is reasonable as a conservative indicator value, but final LED current and brightness depend on the selected LED Vf and MCU pin current limits. The D13 LED must share the U1 pin 19/SCK net after integration.

## Master interface matrix

| Signal | Stage 2 MCU pin | Stage 2 existing net | Stage 3 net | Stage 3 connector/pin | Required integration / conflict |
|---|---:|---|---|---|---|
| D0 | 2 | `/UART_RX_NET` | `STG3_D0` | J2.1 | Explicit join; names differ |
| D1 | 3 | `/UART_TX_NET` | `STG3_D1` | J2.2 | Explicit join; names differ |
| D2 | 4 | unconnected | `STG3_D2` | J2.3 | Join to U1 pin 4 |
| D3 | 5 | unconnected | `STG3_D3` | J2.4 | Join to U1 pin 5 |
| D4 | 6 | unconnected | `STG3_D4` | J2.5 | Join to U1 pin 6 |
| D5 | 11 | unconnected | `STG3_D5` | J2.6 | Join to U1 pin 11 |
| D6 | 12 | unconnected | `STG3_D6` | J2.7 | Join to U1 pin 12 |
| D7 | 13 | unconnected | `STG3_D7` | J2.8 | Join to U1 pin 13 |
| D8 | 14 | unconnected | `STG3_D8` | J3.1 | Join to U1 pin 14 |
| D9 | 15 | unconnected | `STG3_D9` | J3.2 | Join to U1 pin 15 |
| D10 | 16 | unconnected | `STG3_D10` | J3.3 | Join to U1 pin 16 |
| D11/MOSI | 17 | unconnected | `STG3_D11` and `STG3_MOSI` | J3.4; J1.4 | Explicitly join both Stage 3 names at U1 pin 17; separate now |
| D12/MISO | 18 | unconnected | `STG3_D12` and `STG3_MISO` | J3.5; J1.1 | Explicitly join both Stage 3 names at U1 pin 18; separate now |
| D13/SCK | 19 | unconnected | `STG3_D13` | J3.6; J1.3; R1.1 | Join to U1 pin 19; local sharing verified |
| A0 | 23 | unconnected | `STG3_A0` | J4.1 | Join to U1 pin 23 |
| A1 | 24 | unconnected | `STG3_A1` | J4.2 | Join to U1 pin 24 |
| A2 | 25 | unconnected | `STG3_A2` | J4.3 | Join to U1 pin 25 |
| A3 | 26 | unconnected | `STG3_A3` | J4.4 | Join to U1 pin 26 |
| A4 | 27 | unconnected | `STG3_A4` | J4.5 | Join to U1 pin 27 |
| A5 | 28 | unconnected | `STG3_A5` | J4.6 | Join to U1 pin 28 |
| XTAL1 | 9 | unconnected | `STG3_XTAL1` | Y1.1/C1.1 | Join only to U1 pin 9 |
| XTAL2 | 10 | unconnected | `STG3_XTAL2` | Y1.2/C2.1 | Join only to U1 pin 10 |
| AREF | 21 | unconnected | `STG3_AREF` | C3.1 | Join to U1 pin 21; retain capacitor to GND |
| RESET | 1 | `/RESET` | `RESET` | J1.5 | Explicit join to existing reset circuit; names differ |
| MOSI | 17 | unconnected | `STG3_MOSI` | J1.4 | Same physical MCU pin as D11; do not leave as separate integrated net |
| MISO | 18 | unconnected | `STG3_MISO` | J1.1 | Same physical MCU pin as D12; do not leave as separate integrated net |
| SCK | 19 | unconnected | `STG3_D13` | J1.3 | Same physical MCU pin as D13 and LED |
| +5V | 7, 20 | `/+5V` | `+5V` | J1.2; J5.1 | Explicit power-net join; verify no accidental global-name collision |
| GND | 8, 22 | `/GND` | `GND` | J1.6; J5.2 | Explicit power-net join; verify complete return paths |

## Genuine problems and missing items

1. Stage 2 does not expose the required MCU I/O, clock, AREF, ISP, or analog connections.
2. Stage 3 is not integrated; its 23 isolated-label warnings are expected only for a standalone interface sheet.
3. D11/MOSI and D12/MISO are separate Stage 3 nets and require deliberate joining.
4. RESET, D0, D1, +5V, and GND use names that differ from Stage 2’s slash-prefixed net names; names must not be assumed equivalent.
5. CH340C CTS# and R232 treatment remains unresolved in Stage 2.
6. USB shield and SBU handling are unresolved.
7. USB ESD protection is absent.
8. PTC selection is provisional and lacks ratings justification.
9. Crystal manufacturer data is missing.
10. Power-flag/ERC treatment in Stage 2 is not clean.
11. Layout requirements are not yet addressed: crystal routing, decoupling placement, USB D+/D− geometry, ESD placement, and return-current control.

## Required integration decisions

- Choose one explicit net naming scheme and document the cross-sheet mapping.
- Prove the flattened netlist contains one net for each shared MCU signal, not merely matching labels.
- Join D11/MOSI at U1 pin 17, D12/MISO at pin 18, and D13/SCK/LED at pin 19.
- Connect crystal nets only to pins 9 and 10; keep them separate.
- Connect AREF only to U1 pin 21 and its capacitor network.
- Resolve CH340C unused pins from the exact purchased-device datasheet revision.
- Select and document USB ESD, shield, and PTC implementation.
- Re-run full-project ERC and inspect every message after integration; do not suppress violations.

## Prioritized correction plan

1. Resolve Stage 2 CH340C pins 9 and 15, SBU1/SBU2, shield, and ERC label geometry.
2. Select the exact crystal, calculate load capacitors, and document the calculation.
3. Integrate Stage 3 with explicit net mappings and verify a flattened netlist against the matrix above.
4. Add/approve USB ESD and shield strategy; justify the PTC from its datasheet and USB current budget.
5. Verify power flags and all MCU supply/ground pins.
6. Perform PCB placement/routing review only after schematic ERC and netlist checks pass.
7. Run final footprint, assembly, DRC, and manufacturing checks.

## Summary

Stage 2 has a useful verified USB-UART-reset foundation but is electrically incomplete. Stage 3 has verified standalone peripheral/interface topology but is not connected to the MCU. The combined project is therefore **not ready for fabrication, PCB design, or a claim of Arduino compatibility** until the listed integration, protection, CH340C, crystal, and ERC issues are resolved and proven by one flattened netlist.
