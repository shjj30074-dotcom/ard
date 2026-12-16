# Arduino328P_CH340C simulation test report

Date: 2026-12-15

## Previous compilation checkpoint

The existing sketch was not changed. The exact command attempted was:

`arduino-cli compile --fqbn arduino:avr:uno --build-property build.f_cpu=16000000L --output-dir build Arduino328P_CH340C`

It failed to start because `arduino-cli` is not currently on PATH and was not found in the searched existing workspace/system locations. The historical Arduino AVR core directory `C:\Users\Ahmed\AppData\Local\Arduino15\packages\arduino\hardware\avr\1.8.8` still exists, but the referenced `avr-gcc` and `avrdude` executables were not recovered. Full command output is in `COMPILATION_LOG.txt`.

## Restored build checkpoint

Arduino CLI 1.6.0 was installed locally at `tools/arduino-cli/arduino-cli.exe` from the official Arduino CLI Windows 64-bit download. Existing Arduino15 packages were reused; no package directory was deleted.

The AVR core was detected as installed:

`arduino:avr 1.8.8`

The successful command was:

`tools/arduino-cli/arduino-cli.exe compile --fqbn arduino:avr:uno --build-property build.f_cpu=16000000L --output-dir build .`

Compilation result: PASS. The compiler reported 2052 bytes program storage and 188 bytes global RAM. Outputs and complete log are in `build/`:

- `Arduino328P_CH340C.hex`
- `Arduino328P_CH340C.elf`
- `Arduino328P_CH340C.ino.with_bootloader.hex`
- `compile.log`

The existing `.simu` MCU configuration now points to `build/Arduino328P_CH340C.hex` and remains configured for 16 MHz.

SimulIDE functional observation remains NOT VERIFIED: no GUI observation or saved evidence of LED transitions/UART output was obtained in this checkpoint. CH340C, USB-C, USB enumeration, and real uploading remain NOT TESTABLE.

## Functional verification checkpoint

Evidence screenshot: `simulide_screen.png`. It shows SimulIDE 1.1.0 SR2 with the `Arduino328P_CH340C` project window open. Static inspection confirms the MCU references `build/Arduino328P_CH340C.hex`, has `Frequency="16 MHz"`, and has `Ext_Osc="true"`.

The existing circuit wiring is statically confirmed as follows: `mega328-109-PORTB5` connects through `Node-133` to `Buffer-10`, and `Buffer-10` connects to `LedBar-9-led0-pinP`; the LED is configured grounded with a 60 ohm internal resistance. The separate 10 kOhm resistor is connected in the reset network, not in series with the LED.

| Test | Result | Evidence | Explanation |
|---|---|---|---|
| SimulIDE project opened | PASS | `simulide_screen.png` | SimulIDE window visibly shows the project. |
| MCU references newly compiled HEX | PASS | `.simu` line 73; build HEX | Program path points to `build/Arduino328P_CH340C.hex`. |
| MCU clock 16 MHz | PASS | `.simu` line 73 | `Frequency="16 MHz"`. |
| LED connected to PB5/D13 | PASS (static) | `.simu` connectors 206 and 236 | PB5 reaches the LED through the existing buffer. |
| Simulation actively running | NOT VERIFIED | None | No reliable run-state evidence was captured. |
| LED changes state over time | NOT VERIFIED | None | No time-separated visual evidence was captured. |
| UART `BOOT_OK` output | NOT VERIFIED | None | No supported serial-terminal evidence was captured. |
| UART `RX_OK` response | NOT VERIFIED | None | No receive test was performed. |
| CH340C operation | NOT TESTABLE | N/A | No native CH340C model. |
| USB-C enumeration | NOT TESTABLE | N/A | No USB device/host model. |
| Arduino IDE/Optiboot upload | NOT TESTABLE | N/A | No verified virtual COM upload path. |

## Component capability

- SimulIDE version: 1.1.0 SR2 portable build found under `C:/Users/Ahmed/Downloads/SimulIDE_1.1.0-SR2_Win64`.
- ATmega328-class AVR support: present as `data/AVR/megax8/megax8.package`; the existing SimulIDE MCU configuration supports 16 MHz and an external oscillator.
- CH340C native component: NOT FOUND.
- USB-C native connector/USB host enumeration model: NOT FOUND.

## Tests

| Test | Result | Evidence / limitation |
|---|---|---|
| 16 MHz ATmega328P execution | NOT VERIFIED for this new project | The copied circuit contains the prior MCU test configuration; the requested sketch was not compiled in this environment. |
| LED PB5/D13 blink | NOT VERIFIED | Requires loading a HEX built from `Arduino328P_CH340C.ino` and observing the running circuit. |
| UART `BOOT_OK` at 115200 | NOT VERIFIED | No native CH340C. A serial terminal can test the MCU UART only after a valid 115200 firmware HEX is built and connected. |
| UART receive `RX_OK` | NOT VERIFIED | Same limitation. |
| USB-C electrical wiring | NOT TESTABLE in SimulIDE | USB-C and CH340C are placeholders, not simulated devices. |
| USB enumeration | NOT TESTABLE | No USB protocol/device model. |
| Optiboot upload | NOT TESTABLE | No verified virtual COM pair or avrdude upload log. |

No PASS result is claimed. The copied HEX files are retained as prior artifacts and are not claimed to implement this sketch.
