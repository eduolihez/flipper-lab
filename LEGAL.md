# LEGAL (resumen de reglas de uso; pendiente de verificar en fuente oficial)

- Emitir solo en 433,92 MHz y 868 MHz y con mis propios mandos. Recibir y analizar es libre.
- Prohibido inhibir señales (jammers), hacer fuerza bruta de accesos ajenos o emitir hacia sistemas de terceros.
- No copiar ni emular tarjetas o llaves de otras personas.
- BadUSB solo contra la VM del laboratorio, nunca contra equipos ajenos.
- Referencias a contrastar: Ley 11/2022 General de Telecomunicaciones, arts. 197 bis/ter y 264 ter del Código Penal, CNAF (Orden ETD/1449/2021).

## Apps de la SD con riesgo si se usan mal
Se quedan instaladas porque las uso o quiero estudiarlas, pero cada una tiene una regla concreta:

| App | Qué hace | Regla |
|---|---|---|
| `subghz_bruteforcer` | Prueba códigos fijos por fuerza bruta. | Solo con mandos míos. |
| `seed_capturer` | Captura la semilla de un rolling code para predecir el código siguiente. | Solo con mandos míos. |
| `rolling_flaws` | Explota fallos conocidos de implementación de rolling code en mandos concretos. | Solo con mandos míos y con uno que tenga ese fallo. |
| `ble_spam` | Satura con anuncios BLE falsos. | Solo en un sitio controlado y sin gente alrededor: afecta a cualquier móvil cercano, no solo al mío. |

Nota: en esta SD `extend_range.txt` tiene `use_ext_range_at_own_risk: true` e `ignore_default_tx_region: true`. Es decisión mía mantenerlo; la regla de uso de arriba no cambia.
