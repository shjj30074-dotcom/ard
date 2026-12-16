# Stage 3 Symbol Library Diagnosis

No schematic, backup, or symbol definition was modified.

## Official KiCad symbol libraries

KiCad installation:

`C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\`

Official symbol directory:

`C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\share\kicad\symbols\`

Verified files:

| Library | Exact path | Size |
|---|---|---:|
| ATmega | `C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\share\kicad\symbols\MCU_Microchip_ATmega.kicad_sym` | 2,265,529 bytes |
| Device | `C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\share\kicad\symbols\Device.kicad_sym` | 2,582,444 bytes |
| Connector | `C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\share\kicad\symbols\Connector.kicad_sym` | 5,434,400 bytes |

## Library tables

User table:

`C:\Users\Ahmed\AppData\Roaming\kicad\10.0\sym-lib-table`

It points to the official default table:

`C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\share\kicad\template\sym-lib-table`

The official table uses `${KICAD10_SYMBOL_DIR}` for library URIs, including:

```text
(lib (name "MCU_Microchip_ATmega") (type "KiCad") (uri "${KICAD10_SYMBOL_DIR}/MCU_Microchip_ATmega.kicad_sym") ...)
(lib (name "Device") (type "KiCad") (uri "${KICAD10_SYMBOL_DIR}/Device.kicad_sym") ...)
(lib (name "Connector") (type "KiCad") (uri "${KICAD10_SYMBOL_DIR}/Connector.kicad_sym") ...)
```

No separate `C:\Program Files\KiCad\10.0` installation was found. The user-level KiCad installation is the active one.

## API discovery configuration

`kicad-sch-api==0.5.6` discovers libraries through its symbol cache. It checks KiCad environment variables and default installation paths. The reliable explicit configuration is:

```powershell
$env:KICAD_SYMBOL_DIR = 'C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\share\kicad\symbols'
```

The API cache also supports `get_symbol_cache().add_library_path(...)` and `discover_libraries(...)`. Explicitly setting `KICAD_SYMBOL_DIR` avoids dependence on automatic path discovery.

## API symbol-load test

Python interpreter:

`C:\Users\Ahmed\Desktop\Arduino328P_API_Venv\Scripts\python.exe`

Tested library ID:

`MCU_Microchip_ATmega:ATmega328P-P`

With `KICAD_SYMBOL_DIR` set to the official symbol directory, `kicad_sch_api.get_symbol_info(...)` loaded the symbol successfully.

Result:

- Symbol name: `ATmega328P-P`
- Library: `MCU_Microchip_ATmega`
- Units: 2
- Pin count: 28
- Footprint property: `Package_DIP:DIP-28_W7.62mm`
- Pin 2: `PD0` (the ATmega328P RXD/PD0 function)

The complete discovered pin mapping was verified from the API result:

```text
1 RESET/PC6    2 PD0        3 PD1        4 PD2
5 PD3          6 PD4        7 VCC        8 GND
9 XTAL1/PB6   10 XTAL2/PB7 11 PD5       12 PD6
13 PD7        14 PB0       15 PB1       16 PB2
17 PB3        18 PB4       19 PB5       20 AVCC
21 AREF       22 GND       23 PC0       24 PC1
25 PC2        26 PC3       27 PC4       28 PC5
```

## KiCad CLI

`C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\bin\kicad-cli.exe version` returned `10.0.9`.

## Conclusion

Official library location: **FOUND**.

Official ATmega symbol load through the API: **PASS**.

28-pin discovery and pin 2 `PD0` confirmation: **PASS**.

No schematic was created or modified during this diagnosis.
