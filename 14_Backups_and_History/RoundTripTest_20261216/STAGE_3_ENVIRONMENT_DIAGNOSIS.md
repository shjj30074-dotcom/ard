# Stage 3 API Environment Diagnosis

No Stage 2 schematic or project file was modified.

## Python interpreters

`py -0p` reported:

```text
-V:3.13 *        C:\Users\Ahmed\AppData\Local\Programs\Python\Python313\python.exe
-V:Astral/CPython3.11.15 C:\Users\Ahmed\AppData\Roaming\uv\python\cpython-3.11.15-windows-x86_64-none\python.exe
```

The working interpreter that can currently be started reliably is Python 3.11.15 at:

`C:\Users\Ahmed\AppData\Roaming\uv\python\cpython-3.11.15-windows-x86_64-none\python.exe`

Python 3.13.9 is installed at:

`C:\Users\Ahmed\AppData\Local\Programs\Python\Python313\python.exe`

## Previous API test project

The successful test artifacts still exist in:

`C:\Users\Ahmed\Desktop\Arduino328P_API_Test\`

They include the native schematic, project file, netlist, PDF, and ERC report. No `.py`, `.ps1`, `.cmd`, or `.bat` source script was found in that folder or in the searched Desktop/Downloads/temp locations. Therefore the exact historical import statements cannot be recovered from source files.

## Package location

The previous probe environment contains these package artifacts:

`C:\Users\Ahmed\AppData\Local\Temp\kicad_api_probe\kicad_sch_api`

`C:\Users\Ahmed\AppData\Local\Temp\kicad_api_probe\kicad_sch_api-0.5.6.dist-info`

It also contains `kiutils-1.4.8.dist-info` and `kicad_python-0.9.3.dist-info`.

The package directory is not installed into either persistent interpreter’s normal site-packages. With the temporary directory placed on `PYTHONPATH`, the current Python 3.11 import resolves only as an empty namespace (`kicad_sch_api.__file__` is `None` and it exposes no API symbols), indicating that the temporary environment is incomplete or access-restricted rather than a usable installation.

Python 3.13 `pip show kicad-sch-api` reported `Package(s) not found` and its normal import lookup found no `kicad_sch_api` module.

## KiCad availability

KiCad CLI is available at:

`C:\Users\Ahmed\AppData\Local\Programs\KiCad\10.0\bin\kicad-cli.exe`

Verified version: `10.0.9`.

## Recovered dependency facts

The previous environment’s package metadata identifies `kicad-sch-api` distribution version `0.5.6`; the earlier probe also reported the module’s internal version as 0.5.5. The historical workflow used the API operations `get_symbol_info()` and `add_wire_between_pins()` according to the task records, but no source script remains to prove the complete import list.

## Safe recovery procedure

Do not install or overwrite anything yet. First recreate an isolated Python 3.11 virtual environment and install only the identified package/version after confirming its package index/source:

```powershell
uv venv --python 3.11 C:\Users\Ahmed\Desktop\Arduino328P_API_Venv
uv pip install --python C:\Users\Ahmed\Desktop\Arduino328P_API_Venv\Scripts\python.exe kicad-sch-api==0.5.6
```

Then verify before using it on any project:

```powershell
C:\Users\Ahmed\Desktop\Arduino328P_API_Venv\Scripts\python.exe -c "import kicad_sch_api; print(kicad_sch_api); print(dir(kicad_sch_api))"
```

This installation was **not executed** because the user requested the exact command and dependencies before installation and did not authorize package installation in this diagnosis. No existing Python installation, temporary environment, or project was deleted or overwritten.

## Conclusion

Recovery is likely possible using isolated Python 3.11 plus `kicad-sch-api==0.5.6`, but the prior working script and a directly usable package installation are missing. The next safe step is to create the isolated environment, verify the API import and required methods, and only then resume Stage 3 against a fresh copy/checkpoint.
