EESchema Schematic File Version 4
LIBS:power
LIBS:device
LIBS:Connector_Generic
LIBS:MCU_Microchip_ATmega
LIBS:Interface_USB
EELAYER 29 0
EELAYER END
$Descr A4 11693 8268
Sheet 1 1
Title "Arduino328P_CH340C"
Comment1 "USB-C 5V Arduino-compatible ATmega328P / CH340C"
Comment2 "Legacy import source; native KiCad conversion and ERC required"
$EndDescr
Text Notes 700 700 0 100 ~ 20
USB-C VBUS -> F1 500mA PTC -> +5V; CC1/CC2 5.1k pulldowns
Text Notes 700 900 0 100 ~ 20
CH340C SOP-16: pin 2 TXD -> ATmega RXD; pin 3 RXD <- ATmega TXD; pin 13 DTR# -> 100nF -> RESET
Text Notes 700 1100 0 100 ~ 20
ATmega328P-PU: 16MHz crystal, ISP header, D13 LED, accessible GPIO headers
$Comp
L Connector:USB_C_Receptacle_USB2.0 J1
U 1 1 1
P 1800 2200
F 0 "J1" H 1907 3067 50  0000 C CNN
F 1 "USB_C_Receptacle_USB2.0" H 1907 2976 50 0000 C CNN
	1    1800 2200
	1 0 0 -1
$EndComp
$Comp
L Device:Polyfuse F1
U 1 1 2
P 3000 1500
F 0 "F1" V 2775 1500 50 0000 C CNN
F 1 "500mA PTC" V 2866 1500 50 0000 C CNN
	1    3000 1500
	0 1 1 0
$EndComp
$Comp
L Interface_USB:CH340C U1
U 1 1 3
P 4800 2500
F 0 "U1" H 4356 3346 50 0000 C CNN
F 1 "CH340C" H 4356 3255 50 0000 C CNN
	1    4800 2500
	1 0 0 -1
$EndComp
$Comp
L MCU_Microchip_ATmega:ATmega328P-PU U2
U 1 1 4
P 7600 3000
F 0 "U2" H 7070 3046 50 0000 R CNN
F 1 "ATmega328P-PU" H 7070 2955 50 0000 R CNN
	1    7600 3000
	1 0 0 -1
$EndComp
$Comp
L Device:Crystal Y1
U 1 1 5
P 7600 5000
F 0 "Y1" V 7554 5131 50 0000 L CNN
F 1 "16MHz" V 7645 5131 50 0000 L CNN
	1    7600 5000
	0 1 1 0
$EndComp
$Comp
L Device:C C1
U 1 1 6
P 7200 5350
F 0 "C1" H 7315 5396 50 0000 L CNN
F 1 "22pF" H 7315 5305 50 0000 L CNN
	1    7200 5350
	1 0 0 -1
$EndComp
$Comp
L Device:C C2
U 1 1 7
P 8000 5350
F 0 "C2" H 8115 5396 50 0000 L CNN
F 1 "22pF" H 8115 5305 50 0000 L CNN
	1    8000 5350
	1 0 0 -1
$EndComp
$Comp
L Device:R R1
U 1 1 8
P 6500 1800
F 0 "R1" H 6570 1846 50 0000 L CNN
F 1 "10k" H 6570 1755 50 0000 L CNN
	1    6500 1800
	1 0 0 -1
$EndComp
$Comp
L Device:LED D1
U 1 1 9
P 6500 4700
F 0 "D1" V 6539 4582 50 0000 R CNN
F 1 "D13" V 6448 4582 50 0000 R CNN
	1    6500 4700
	0 -1 -1 0
$EndComp
$Comp
L Device:R R2
U 1 1 10
P 6500 4200
F 0 "R2" H 6570 4246 50 0000 L CNN
F 1 "1k" H 6570 4155 50 0000 L CNN
	1    6500 4200
	1 0 0 -1
$EndComp
$Comp
L Device:C C3
U 1 1 11
P 4000 1800
F 0 "C3" H 4115 1846 50 0000 L CNN
F 1 "100nF V3" H 4115 1755 50 0000 L CNN
	1    4000 1800
	1 0 0 -1
$EndComp
$Comp
L Device:C C4
U 1 1 12
P 5500 1800
F 0 "C4" H 5615 1846 50 0000 L CNN
F 1 "100nF VCC" H 5615 1755 50 0000 L CNN
	1    5500 1800
	1 0 0 -1
$EndComp
$Comp
L Device:C C5
U 1 1 13
P 6000 2500
F 0 "C5" V 5748 2500 50 0000 C CNN
F 1 "100nF DTR" V 5839 2500 50 0000 C CNN
	1    6000 2500
	0 1 1 0
$EndComp
$Comp
L Connector_Generic:Conn_01x06 J2
U 1 1 14
P 9600 2500
F 0 "J2" H 9680 2492 50 0000 L CNN
F 1 "ISP" H 9680 2401 50 0000 L CNN
	1    9600 2500
	1 0 0 -1
$EndComp
Text Label 3300 1500 0 50 ~ 0
+5V
Text Label 4000 2500 2 50 ~ 0
USB_D+
Text Label 4000 2600 2 50 ~ 0
USB_D-
Text Label 5600 2300 0 50 ~ 0
UART_TX
Text Label 5600 2400 0 50 ~ 0
UART_RX
Text Label 6500 2500 2 50 ~ 0
RESET
Text Label 7000 2500 2 50 ~ 0
UART_RX
Text Label 7000 2600 2 50 ~ 0
UART_TX
Text Label 6500 4050 2 50 ~ 0
PB5_D13
Text Label 9000 2300 2 50 ~ 0
MOSI
Text Label 9000 2400 2 50 ~ 0
VCC
Text Label 9000 2500 2 50 ~ 0
RESET
Text Label 9000 2600 2 50 ~ 0
SCK
Text Label 9000 2700 2 50 ~ 0
MISO
Text Label 9000 2800 2 50 ~ 0
GND
Text Notes 700 6500 0 80 ~ 12
Design notes: USB-C A6/B6 join USB_D+; A7/B7 join USB_D-. CC1/CC2 each 5.1k to GND. CH340C pin 7 NC and pin 8 OUT# left unused. Use SOP-16-to-DIP adapter for breadboard assembly.
Text Notes 700 6800 0 80 ~ 12
Optiboot is not inherent in a blank ATmega328P. Program bootloader and fuses via ISP before serial upload; retain ISP header for recovery.
$EndSCHEMATC
