# BadBT — mismos payloads, por Bluetooth

No hay scripts propios aquí: se reutilizan los de `../badusb/` (son DuckyScript normal, el protocolo de transporte no cambia la sintaxis).

## Diferencia con BadUSB
- En la app Bad USB/Bad KB de Unleashed, target `Bluetooth` en vez de `USB`.
- El Flipper se empareja como teclado Bluetooth con la VM (hay que emparejarlo primero en Windows, como cualquier teclado BT).
- No necesita el cable conectado al PC: esto es lo que lo hace interesante para el laboratorio — mide si las detecciones basadas en "nuevo dispositivo HID por USB" se saltan cuando el teclado llega por BLE.

## Uso
1. Snapshot de la VM, Defender activo.
2. Empareja el Flipper por Bluetooth con la VM (ajustes → Bluetooth → añadir dispositivo).
3. App Bad USB/Bad KB → target `Bluetooth` → elige el mismo `.txt` de `badusb/` (p. ej. `recon_whoami.txt`).
4. Anota: si emparejó sin pedir confirmación visible, si Defender avisó igual que por USB, y qué alerta salió.

## Nota
Esto no necesita módulo: el Flipper de serie trae Bluetooth integrado. Solo hace falta el firmware Unleashed, que ya tienes.
