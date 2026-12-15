import json
import time
from datetime import datetime, timezone

import boto3
from pymodbus.client import ModbusTcpClient

# Modbus (the PLC)
PLC_HOST = "127.0.0.1"
PLC_PORT = 502
TEMP_REGISTER = 0
ALARM_COIL = 0

# Local AWS emulator only
ENDPOINT = "http://localhost:4567"
PROFILE = "floci-sender"
QUEUE_NAME = "plc-telemetry"
DEVICE_ID = "plc-lab-1"

# Safety check: refuse to run against anything except the local emulator
if not ENDPOINT.startswith("http://localhost"):
    raise SystemExit("Refusing to run: endpoint is not the local emulator")

session = boto3.Session(profile_name=PROFILE)
sqs = session.client("sqs", endpoint_url=ENDPOINT)
queue_url = sqs.get_queue_url(QueueName=QUEUE_NAME)["QueueUrl"]

plc = ModbusTcpClient(PLC_HOST, port=PLC_PORT)
if not plc.connect():
    raise SystemExit("Could not connect to the Modbus server")

try:
    while True:
        temp = plc.read_holding_registers(TEMP_REGISTER, count=1)
        alarm = plc.read_coils(ALARM_COIL, count=1)

        if temp.isError() or alarm.isError():
            print("Modbus read error:", temp, alarm)
        else:
            reading = {
                "device_id": DEVICE_ID,
                "timestamp": datetime.now(timezone.utc).isoformat(),
                "temp": temp.registers[0],
                "high_alarm": bool(alarm.bits[0]),
            }
            sqs.send_message(QueueUrl=queue_url, MessageBody=json.dumps(reading))
            print("sent:", reading)

        time.sleep(1)
except KeyboardInterrupt:
    print("Stopped")
finally:
    plc.close()
