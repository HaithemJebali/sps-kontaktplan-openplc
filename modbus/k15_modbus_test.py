# Modbus-Test für das Projekt k15_modbus (pymodbus 3.x)
import time
from pymodbus.client import ModbusTcpClient

c = ModbusTcpClient("127.0.0.1", port=502)
c.connect()

def tippen(offset):
    c.write_coil(offset, True);  time.sleep(0.3)
    c.write_coil(offset, False); time.sleep(0.3)

tippen(8)                                   # %MX0.0 Cmd_Start
print("Band:", c.read_coils(0, count=1).bits[0])                # %QX0.0
print("Stueck:", c.read_holding_registers(0, count=1).registers[0])  # %QW0
tippen(9)                                   # %MX0.1 Cmd_Stopp
print("Band:", c.read_coils(0, count=1).bits[0])
c.close()
