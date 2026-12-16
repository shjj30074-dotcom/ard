# Arduino328P_CH340C pin mapping

This is the intended hardware wiring. SimulIDE 1.1.0 SR2 does not provide a native CH340C or USB-C device, so those parts are represented as labeled interface placeholders; the UART test can only use SimulIDE's serial-terminal/serial-port side when connected.

| Function | Connection |
|---|---|
| USB-C VBUS | 500 mA PTC -> +5V |
| USB-C CC1/CC2 | 5.1 kOhm each to GND |
| USB D+ / D- | Duplicate contacts joined; D+ -> CH340C pin 5, D- -> pin 6 |
| CH340C VCC/GND | pin 16 -> +5V; pin 1 -> GND |
| CH340C UART | pin 2 TXD -> ATmega RXD pin 2; pin 3 RXD <- ATmega TXD pin 3 |
| CH340C reset | pin 13 DTR# -> 100 nF -> ATmega RESET pin 1 |
| CH340C support | pin 4 V3 -> 100 nF to GND; pin 15 R232 -> GND; pin 7 NC |
| ATmega power | pins 7,20 -> +5V; pins 8,22 -> GND |
| ATmega clock | pins 9/10 -> 16 MHz crystal; 22 pF from each side to GND |
| ATmega reset | 10 kOhm to +5V and pushbutton to GND |
| ISP | MOSI 17, MISO 18, SCK 19, RESET 1, VCC +5V, GND GND |
