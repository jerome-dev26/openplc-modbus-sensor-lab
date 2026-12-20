# openplc-modbus-sensor-lab

A small industrial (OT) to cloud lab. A PLC program simulates a temperature sensor and a high-temperature alarm and serves both over Modbus TCP. A Python forwarder reads them and sends each reading to an encrypted AWS SQS queue, using an identity that is only allowed to send.

The cloud side runs against [floci](https://floci.io), a free local AWS emulator, so it costs nothing and cannot touch a real AWS account. See [Limits and honesty notes](#limits-and-honesty-notes) for what this does and does not prove.

## What it does

- **Simulates a temperature sensor.** A Structured Text (ST) program moves a value between 20 and 80 in a triangle wave.
- **Raises an alarm.** A Ladder Diagram (LD) program turns on `high_alarm` when the temperature is above 70.
- **Publishes the data over Modbus TCP.** The OpenPLC Runtime serves the values on port 502.
- **Forwards readings to the cloud.** `forward_to_sqs.py` polls Modbus once per second and sends a JSON message to an SQS queue.
- **Applies least privilege.** The forwarder uses an IAM user that can only send to one queue and can use one KMS key to encrypt. It cannot read, list or delete anything.

```
+-------------------+     +-------------------------+     +--------------------+     +---------------------------+
| main (ST)         |     | OpenPLC Runtime         |     | forward_to_sqs.py  |     | floci (local AWS)         |
|  simulates temp   | --> |  Modbus TCP, port 502   | --> |  polls once/sec    | --> |  SQS queue, KMS-encrypted |
| alarm_check (LD)  |     |  holding reg + coil     |     |  send-only IAM user|     |  plc-telemetry            |
|  temp > 70: alarm |     +-------------------------+     +--------------------+     +---------------------------+
+-------------------+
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
| Python libraries | `pymodbus`, `boto3` |
| Cloud emulator | floci (Docker image `floci/floci`), SQS, IAM, KMS |
| AWS CLI | v2 |
| Host OS | Ubuntu |

## Repository layout

```
openplc-modbus-sensor-lab/
├── devices/            # OpenPLC device and Modbus server configuration
├── docs/               # Screenshots
├── pous/programs/      # PLC programs: main (ST), alarm_check (LD)
├── policies/           # IAM policy template for the sender
├── scripts/            # setup-floci.sh: rebuilds the local cloud setup
├── forward_to_sqs.py   # Modbus to SQS forwarder
├── read_plc.py         # Modbus reader (prints values)
├── project.json        # OpenPLC project file
├── LICENSE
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

Both programs run in the same cyclic task, with `main` listed before `alarm_check`.

> The task scans much faster than the forwarder samples (once per second), so consecutive readings look like jumps along the triangle wave and not a smooth line.

## Getting started

### Prerequisites

- Docker
- OpenPLC Editor 4.4.0
- Python 3.9 or newer
- AWS CLI v2 (used only against the local emulator)

### 1. Install the OpenPLC Runtime

```bash
git clone https://github.com/Autonomy-Logic/openplc-runtime.git
cd openplc-runtime
sudo ./install.sh
docker ps    # the openplc-runtime container should show (healthy)
```

This version runs in Docker, so there is no `systemctl` service. Use `docker logs -f openplc-runtime` to watch its output.

### 2. Load the program

1. Open this project in the OpenPLC Editor.
2. In the **Resource** tab, under *Global Variables*, set the Locations: `temp` at `%QW0` and `high_alarm` at `%QX0.0`.
3. Open **Servers, modbus_server** and set the *Buffer Mapping*: holding registers `%QW` = `1` and coils `%QX` = `8`. Leave the other fields at `0`.
4. In **Device, Configuration**, select *OpenPLC Runtime v4*, enter `127.0.0.1` (the runtime is on the same machine) and click **Connect**.
5. Build and upload. The console should end with `Upload complete` and `PLC started`, and the status should read `PLC: RUNNING`.

> If the build fails with *"located variables have no producer"*, the Modbus server isn't publishing the addresses yet. Recheck steps 2 and 3.

### 3. Check Modbus is serving

```bash
sudo ss -tlnp | grep 502
python read_plc.py
```

### 4. Start the local AWS emulator

Run floci with IAM enforcement switched on. Without it the emulator accepts every request and the least-privilege policy proves nothing.

```bash
docker run -d --name floci-iam \
  -p 127.0.0.1:4567:4566 \
  -e FLOCI_SERVICES_IAM_ENFORCEMENT_ENABLED=true \
  --restart unless-stopped \
  floci/floci:latest
```

The port is bound to `127.0.0.1`, so only your own machine can reach it.

### 5. Create the AWS resources

Create an AWS CLI profile named `floci` with dummy credentials that point at the emulator. Keep it separate from any real AWS profile:

```bash
aws configure set aws_access_key_id test --profile floci
aws configure set aws_secret_access_key test --profile floci
aws configure set region us-east-1 --profile floci
aws configure set endpoint_url http://localhost:4567 --profile floci
```

Then run the setup script from the project folder:

```bash
bash scripts/setup-floci.sh
```

It creates a KMS key, an encrypted SQS queue (`plc-telemetry`), a send-only IAM user and a `floci-sender` profile. It refuses to run against any non-local endpoint. The emulator keeps its data in memory, so run the script again after the container restarts (start from a fresh container).

### 6. Run the forwarder

```bash
python3 -m venv venv
source venv/bin/activate
pip install pymodbus boto3
python forward_to_sqs.py
```

Example output:

```
sent: {'device_id': 'plc-lab-1', 'timestamp': '2026-12-15T15:09:53+00:00', 'temp': 53, 'high_alarm': False}
sent: {'device_id': 'plc-lab-1', 'timestamp': '2026-12-15T15:09:54+00:00', 'temp': 57, 'high_alarm': False}
```

Stop it with `Ctrl+C`.

### 7. Read the messages as the owner

```bash
aws --profile floci --endpoint-url http://localhost:4567 sqs receive-message \
  --queue-url http://localhost:4567/000000000000/plc-telemetry \
  --max-number-of-messages 3
```

### 8. Prove the sender is restricted

```bash
Q=http://localhost:4567/000000000000/plc-telemetry
aws --profile floci-sender sqs send-message --queue-url $Q --message-body '{"test":"allowed"}'
aws --profile floci-sender sqs receive-message --queue-url $Q
aws --profile floci-sender sqs list-queues
```

The send succeeds. The receive and list calls are denied with `AccessDeniedException`.
**Denied-Access**
![Sender denied read and list](docs/access-denied.png)

## Security design

| Area | Decision | Why |
|---|---|---|
| Identity | The forwarder uses its own IAM user, `plc-sender` | A leaked key cannot be used for anything outside this job |
| Permissions | `sqs:SendMessage` and `sqs:GetQueueUrl` on one queue; `kms:GenerateDataKey` and `kms:Decrypt` on one key | Least privilege. The sender can deliver readings but cannot read, list or delete them |
| Encryption at rest | SQS server-side encryption with a customer-managed KMS key | A second lock with its own access rules and audit trail |
| Safety check | `forward_to_sqs.py` and the setup script refuse non-local endpoints | Prevents accidentally writing to a real AWS account |
| Credentials | Dummy local keys only; nothing from `~/.aws/` is committed | No secrets in the repository |
| Network exposure | Emulator bound to `127.0.0.1` | Not reachable from other machines |

## Limits and honesty notes

- **The cloud side is an emulator.** Floci accepts any credentials by default. IAM enforcement is an opt-in setting, and I turned it on. The denied `receive-message` and `list-queues` calls above show that the SQS permissions are enforced there.
- **KMS permissions are not verified.** On real AWS, sending to a queue encrypted with a customer-managed key fails unless the sender may use the key. The policy grants that, but I have not confirmed that floci checks it. This should be tested on a real AWS account with a billing alarm in place.
- **Modbus TCP has no authentication or encryption.** Anyone who can reach port 502 can read the values and, depending on configuration, write them. The runtime listens on all interfaces (`0.0.0.0:502`), so on a shared network restrict it with a host firewall or stop the containers when not in use.
- **The runtime's web/API ports (8443, 8445)** use a self-signed certificate, so browsers show a warning.
- **Fake readings are possible.** The sender can inject false data into the queue if its keys leak. The current design limits what else an attacker can do, but it does not authenticate the data itself.

## Troubleshooting

| Symptom | Likely cause and fix |
|---|---|
| `Connection refused` on port 502 | The PLC isn't running. Check `docker logs openplc-runtime 2>&1 \| grep "PLC State" \| tail -3`. If it is `EMPTY`, `STOPPED` or `ERROR`, reconnect the Editor to `127.0.0.1` and upload again |
| Runtime log: *watchdog fault, restarting in SAFE MODE, PLC program will NOT be loaded* | The PLC loop stalled (for example the machine slept or was overloaded). Upload the program again from the Editor |
| Editor shows `PLC: ERROR` on a `10.x.x.x` address | The machine's network address changed. Use `127.0.0.1` when the Editor and runtime share a machine |
| `NonExistentQueue` or `UnrecognizedClientException` | The emulator restarted and lost its data. Recreate the container and run `scripts/setup-floci.sh` again |
| Sender can read or list the queue | IAM enforcement is off. Start floci with `FLOCI_SERVICES_IAM_ENFORCEMENT_ENABLED=true` |

## Roadmap

- [x] Simulated sensor and alarm logic (ST and LD)
- [x] Modbus TCP server on the OpenPLC Runtime
- [x] Python client reading live values
- [x] Forward readings to an SQS queue
- [x] Send-only IAM identity, with denied read and list verified on the emulator
- [x] KMS-encrypted queue, with the whole setup scripted
- [ ] Alerting: a Lambda function that reads the queue and notifies through SNS when `high_alarm` is true
- [ ] Retry logic so the forwarder reconnects when the PLC restarts
- [ ] Threat model for connecting OT to the cloud
- [ ] Repeat the security checks on a real AWS account (with a billing alarm)

## Why this project

Industrial control systems were built for isolated networks, and companies are now connecting them to IT systems and the cloud. This project combines PLC programming with cloud and security practice to explore that boundary.

## Author

***Jerome Wachira***
GitHub: [jerome-dev26](https://github.com/jerome-dev26) | LinkedIn: [jerome-wachira](https://www.linkedin.com/in/jerome-wachira)

## Licence

This project is released under the [MIT Licence](LICENSE).

The OpenPLC Runtime and Editor are separate projects with their own licences (the open-source target runs under GPLv3). They are not included in this repository.
