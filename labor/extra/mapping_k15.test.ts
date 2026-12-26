import { calculateModbusAddressMapping, resolveAddressQuery } from '../frontend/utils/modbus/address-mapping'
test('k15 Uebung 1 und 2', () => {
  const m = calculateModbusAddressMapping({ holdingRegisters: { qwCount: 4, mwCount: 1, mdCount: 0, mlCount: 0 }, coils: { qxBits: 16, mxBits: 8 } } as any)
  console.log(JSON.stringify(m.coils.rows.map(r => [r.segment, r.plcAddressStart, r.plcAddressEnd, r.modbusStart, r.modbusEnd])))
  console.log(JSON.stringify(m.holdingRegisters.rows.map(r => [r.segment, r.plcAddressStart, r.plcAddressEnd, r.modbusStart, r.modbusEnd])))
  console.log(JSON.stringify(m.holdingRegisters.modiconRange), JSON.stringify(m.coils.modiconRange))
})
