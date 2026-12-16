import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
GEN = r'C:\Users\Ahmed\OneDrive\Desktop\kicad_gen_poc_20261216'
sys.path.insert(0, GEN)
import kicad_gen as K
from kicad_gen import Part, wire, gnd, rail, pwr_flag, glabel, load, use

K.configurar('Arduino328P_CH340C_Stage3_Standalone', custom_lib='Stage3_Custom')
root = K.Sheet('STAGE3', 'Arduino328P_CH340C_Stage3_Standalone.kicad_sch', 'A3', 'Arduino-compatible Stage 3 child')
use(root)

C = load('Device','C'); CP = load('Device','C_Polarized'); XTAL = load('Device','Crystal')
R = load('Device','R'); LED = load('Device','LED')
ISP = load('Connector_Generic','Conn_02x03_Odd_Even')
H8 = load('Connector_Generic','Conn_01x08')
H6 = load('Connector_Generic','Conn_01x06'); H2 = load('Connector_Generic','Conn_01x02')
P5 = load('power','+5V')

FP_C = 'Capacitor_SMD:C_0603_1608Metric'
FP_CP = 'Capacitor_SMD:C_0805_2012Metric'
FP_X = 'Crystal:Crystal_SMD_3215-2Pin_3.2x1.5mm'
FP_R = 'Resistor_SMD:R_0603_1608Metric'
FP_LED = 'LED_SMD:LED_0603_1608Metric'
FP_ISP = 'Connector_PinHeader_2.54mm:PinHeader_2x03_P2.54mm_Vertical'
FP_H2 = 'Connector_PinHeader_2.54mm:PinHeader_1x02_P2.54mm_Vertical'
FP_H6 = 'Connector_PinHeader_2.54mm:PinHeader_1x06_P2.54mm_Vertical'
FP_H8 = 'Connector_PinHeader_2.54mm:PinHeader_1x08_P2.54mm_Vertical'

def label_pin(part, pinno, name, dx=8):
    x,y = part.pin(pinno)
    # Place the global label directly on the verified pin endpoint.  No label
    # stub is needed, which prevents label stubs from crossing adjacent nets.
    glabel(name,x,y,angle=180 if dx < 0 else 0,shape='bidirectional')

# Clock: crystal pins 1/2, labels at the two terminals, body pin 3/4 grounded where present.
y = Part('Y1','16MHz',XTAL,55,35,footprint=FP_X)
label_pin(y,1,'STG3_XTAL1',-8); label_pin(y,2,'STG3_XTAL2')
cxt1 = Part('C1','22pF',C,40,45,footprint=FP_C); cxt2 = Part('C2','22pF',C,75,45,footprint=FP_C)
wire(cxt1.pin(1),(cxt1.pin(1)[0],y.pin(1)[1]),y.pin(1)); wire(cxt2.pin(1),(cxt2.pin(1)[0],y.pin(2)[1]),y.pin(2)); gnd(*cxt1.pin(2)); gnd(*cxt2.pin(2))

def shunt(ref,val,x,y0,net,fp=FP_C,polar=False):
    p=Part(ref,val,CP if polar else C,x,y0,footprint=fp)
    label_pin(p,1,net,6); gnd(*p.pin(2)); return p

shunt('C3','100nF',95,32,'STG3_AREF')
shunt('C4','100nF',95,45,'+5V')
shunt('C5','100nF',115,45,'+5V')
shunt('C6','10uF',135,45,'+5V',FP_CP,True)

# ISP pins: connector pin order is the requested standard 2x3 numbering.
j=Part('J1','AVR ISP 2x3',ISP,155,30,footprint=FP_ISP)
for pin,name in [('1','STG3_MISO'),('3','STG3_D13'),('4','STG3_MOSI'),('5','RESET')]: label_pin(j,pin,name,8)
rail('+5V',*j.pin(2),P5); gnd(*j.pin(6))

# D13 LED path.
r=Part('R1','1k',R,55,75,footprint=FP_R); d=Part('D1','D13 LED',LED,75,75,rot=90,footprint=FP_LED)
label_pin(r,1,'STG3_D13',-8)
wire(r.pin(2),(r.pin(2)[0]+5,r.pin(2)[1]),(r.pin(2)[0]+5,d.pin(2)[1]),d.pin(2))
gnd(*d.pin(1))

# Digital header D0..D13; use two 1x08 headers so every pin is individually exposed.
hd1=Part('J2','DIGITAL D0-D7',H8,185,55,footprint=FP_H8)
hd2=Part('J3','DIGITAL D8-D13',H6,205,55,footprint=FP_H6)
for i in range(8): label_pin(hd1,str(i+1),f'STG3_D{i}',8)
for i in range(6): label_pin(hd2,str(i+1),f'STG3_D{i+8}',8)

# Analog header A0..A5.
ha=Part('J4','ANALOG A0-A5',H6,225,35,footprint=FP_H6)
for i in range(6): label_pin(ha,str(i+1),f'STG3_A{i}',8)

# Accessible power header.
pw=Part('J5','+5V/GND',H2,225,75,footprint=FP_H2); rail('+5V',*pw.pin(1),P5); gnd(*pw.pin(2)); pwr_flag(*pw.pin(1)); pwr_flag(*pw.pin(2))

K.chequear_geometria(root)
K.chequear_referencias([root])
K.write_sheet(root,HERE,rev='A',company='Stage 3',date='2026-12-16')
K.write_custom_lib(HERE)
K.write_project(HERE)
print('Generated standalone Stage 3 schematic')
