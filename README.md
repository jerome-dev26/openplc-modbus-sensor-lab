# openplc-modbus-sensor-lab

A small industrial (OT) lab: a PLC program simulates a temperature sensor and a high-temperature alarm, serves both over Modbus TCP, and a Python client reads them live.

This is the first stage of a larger project on moving industrial sensor data into the cloud (AWS) securely. See the [Roadmap](#roadmap).

## What it does

- **Simulates a temperature sensor.** A Structured Text (ST) program moves a value between 20 and 80 in a triangle wave.
- **Raises an alarm.** A Ladder Diagram (LD) program turns on `high_alarm` when the temperature is above 70.
- **Publishes the data over Modbus TCP.** The OpenPLC Runtime serves the values on port 502.
- **Reads them from outside the PLC.** A Python script polls the Modbus server once per second and prints the values.

```
| main (ST)           |        | OpenPLC Runtime (Docker)  |  TCP   | read_plc.py      |
|  simulates temp     | -----> |  Modbus server, port 502  | -----> |  polls once/sec  |
| alarm_check (LD)    |        |  holding reg + coil       |  502   |  prints values   |
|  temp > 70 -> alarm |	       |			   |	    |		       |

```

## Screenshots

**Debugger: ladder alarm and temperature chart**

![Debugger with ladder alarm and temperature chart](docs/debugger-ladder-chart.png)

**Python client output**

![Terminal output from read_plc.py](docs/client-output.png)

## Tech stack

| Component | Version / detail |
|---|---|
| OpenPLC Editor | 4.4.0 |
| OpenPLC Runtime | v4.4.0 (Docker) |
| PLC languages | Structured Text, Ladder Diagram (IEC 61131-3) |
| Protocol | Modbus TCP, port 502 |
| Client | Python 3, [`pymodbus`](https://pypi.org/project/pymodbus/) |
| Host OS | Ubuntu |

## Repository layout

```
openplc-modbus-sensor-lab/
├── devices/         # OpenPLC Editor project files
├── pous/            # OpenPLC Editor project files
├── project.json/    # OpenPLC Editor project files
├── docs/            # Screenshots
├── read_plc.py      # Modbus client
├── .gitignore
├── .gitattributes
└── README.md
```

> `pous/programs/` holds the PLC programs: `main` (Structured Text, saved as `.st`) and `alarm_check` (Ladder Diagram, saved as `.ld`). GitHub's language detector misreads these extensions as Smalltalk and Linker Script, so they are excluded from the language statistics.

## The PLC program

**`main` (Structured Text)** changes `temp` by 1 each scan cycle and reverses direction at 80 and at 20.

```
IF rising THEN
  temp := temp + 1;
ELSE
  temp := temp - 1;
END_IF;

IF temp >= 80 THEN rising := FALSE; END_IF;
IF temp <= 20 THEN rising := TRUE;  END_IF;
```

**`alarm_check` (Ladder Diagram)** compares `temp` with 70 using a `GT` block and drives the `high_alarm` coil.

**Global variables** are shared by both programs and exposed over Modbus. They are defined, with their Locations, on the **Resource** tab:

| Variable | Type | Location | Modbus type | Offset | Modicon address |
|---|---|---|---|---|---|
| `temp` | INT | `%QW0` | Holding register | `0` | `400001` |
| `high_alarm` | BOOL | `%QX0.0` | Coil | `0` | `000001` |

Both programs run in the same cyclic task (`task0`, 20 ms), with `main` listed before `alarm_check`.

## Getting started

### Prerequisites

- Docker
- OpenPLC Editor 4.4.0
- Python 3.9 or newer

### 1. Install the OpenPLC Runtime

```bash
git clone https://github.com/Autonomy-Logic/openplc-runtime.git
cd openplc-runtime
sudo ./install.sh
docker ps    # the openplc-runtime container should show (healthy)
```

This version runs in Docker, so there is no `systemctl` service. Use `docker logs -f openplc-runtime` to watch its output.

### 2. Load the program

1. Open the project in the OpenPLC Editor.
2. Assign Modbus addresses. In the **Resource** tab, under *Global Variables*, set the Location for each variable:

   | Variable | Location |
   |---|---|
   | `temp` | `%QW0` |
   | `high_alarm` | `%QX0.0` |

3. Publish those addresses. Open **Servers → modbus_server** and set the *Buffer Mapping*:

   | Field | Value |
   |---|---|
   | Holding registers `%QW` | `1` |
   | Coils `%QX` | `8` |

   Leave the other fields at `0`. The *Address Mapping Reference* table on the same page should now list `%QW0` (Modbus offset 0) and `%QX0.0` to `%QX0.7`.
4. Connect to the runtime. In **Device → Configuration**, select *OpenPLC Runtime v4*, enter the runtime's IP address and click **Connect**. The status shows `PLC: EMPTY` until a program is loaded.
5. Build and upload the project. The console should end with `Upload complete` and `PLC started`, and the status should change to `PLC: RUNNING`.

> If the build fails with *"located variables have no producer"*, the Modbus server isn't publishing the addresses yet. Recheck steps 2 and 3.

### 3. Check that Modbus is listening

```bash
sudo ss -tlnp | grep 502
```

You should see `plc_main` listening on port 502.

### 4. Run the Python client

```bash
python3 -m venv venv
source venv/bin/activate
pip install pymodbus
python read_plc.py
```

Example output:

```
temp=63  high_alarm=False
temp=62  high_alarm=False
...
temp=71  high_alarm=True
```

Press `Ctrl+C` to stop.

## Security notes

This is a lab setup and is **not** hardened for production.

- **Modbus TCP has no authentication or encryption.** Anyone who can reach port 502 can read the values and, depending on configuration, write them.
- In this setup the Modbus server listens on all interfaces (`0.0.0.0:502`). On a shared or untrusted network, restrict access with a host firewall.
- The runtime's web/API port (8443) uses a self-signed certificate, so browsers show a warning.
- No credentials are stored in this repository. The AWS stage will use least-privilege IAM roles and no long-lived keys.

## Roadmap

- [x] Simulated sensor and alarm logic (ST and LD)
- [x] Modbus TCP server on the OpenPLC Runtime
- [x] Python client reading live values
- [ ] Forward readings to AWS with least-privilege access
- [ ] Encrypt data in transit and at rest
- [ ] Add logging and alerting on the cloud side
- [ ] Document the threat model for connecting OT to the cloud

## Why this project

Industrial control systems were built for isolated networks, and companies are now connecting them to IT systems and the cloud. This project combines PLC programming with cloud and security practice to explore that boundary.

## Author

***Jerome Wachira***
GitHub: [jerome-dev26](https://github.com/jerome-dev26) | LinkedIn: [jerome-wachira](https://www.linkedin.com/in/jerome-wachira)

## Licence

This project is released under the [MIT Licence](LICENSE).

The OpenPLC Runtime and Editor are separate projects with their own licences (the open-source target runs under GPLv3). They are not included in this repository.
