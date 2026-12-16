# Arduino328P_CH340C wiring guide

This standalone hardware design is not yet a native KiCad `.kicad_sch`; the included `.sch` is a legacy import source and requires conversion/review in KiCad before use.

Power: USB-C VBUS contacts A4/A9/B4/B9 -> 500 mA PTC -> +5V. USB-C GND contacts -> common GND. CC1 and CC2 each use 5.1 kOhm to GND. Place 10 uF and 100 nF across +5V/GND.

CH340C: pin 1 GND, 2 TXD -> ATmega pin 2 RXD, 3 RXD <- ATmega pin 3 TXD, 4 V3 -> 100 nF to GND, 5 UD+ -> USB D+, 6 UD- -> USB D-, 7 NC, 8 OUT# unused, 13 DTR# -> 100 nF -> RESET, 15 R232 -> GND, 16 VCC -> +5V with 100 nF to GND.

ATmega328P-PU: pins 7/20 +5V, 8/22 GND, pin 1 reset with 10 kOhm pull-up and pushbutton to GND, pins 9/10 crystal with 22 pF each to GND, pin 21 AREF 100 nF to GND. ISP: MOSI 17, MISO 18, SCK 19, RESET 1, VCC, GND.
