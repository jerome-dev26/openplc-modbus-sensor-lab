import time
from pymodbus.client import ModbusTcpClient

HOST = "127.0.0.1"
PORT = 502
TEMP_REGISTER = 0   # holding register offset for temp (check the mapping table)
ALARM_COIL = 0      # coil offset for high_alarm (check the mapping table)

client = ModbusTcpClient(HOST, port=PORT)

if not client.connect():
    raise SystemExit("Could not connect to the Modbus server")

try:
    while True:
        temp = client.read_holding_registers(TEMP_REGISTER, count=1)
        alarm = client.read_coils(ALARM_COIL, count=1)

        if temp.isError() or alarm.isError():
            print("Read error:", temp, alarm)
        else:
            print(f"temp={temp.registers[0]}  high_alarm={alarm.bits[0]}")

        time.sleep(1)
except KeyboardInterrupt:
    print("Stopped")
finally:
    client.close()
