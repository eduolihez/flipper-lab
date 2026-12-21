# BadBT: los mismos payloads, por Bluetooth

No hay scripts aparte. Se usan los de `../badusb/`: el DuckyScript es el mismo vaya por cable o por Bluetooth.

## Cómo funciona en la 098
- En Unleashed `unlshd-098` es la misma app Bad USB. En Config, Connection pasa de `USB` a `BLE`.
- Los ajustes viven en `/ext/badusb/.badusb.settings` y la app no lee ningún otro fichero. Los `.badkb.settings`, `badkb/` y `badbt/` que había en la SD eran de otro firmware y hacían pasar el Flipper por un `JBL_4582` o un `Control Opiron`. Están archivados.
- El nombre Bluetooth es `FlipperLab` (Config, Set Device Name). Si lo dejas vacío, el firmware pone `BadUSB <nombre del Flipper>`.
- La MAC, por defecto, sale de la del propio Flipper. Si hace falta otra, tienes Randomize MAC Address o Set MAC Address en Config.
- El emparejamiento va con `PIN Y/N` (en el fichero, `ble_pairing: 2`). La VM y el Flipper enseñan el mismo PIN y hay que aceptarlo en los dos lados. Persist Pairing está activado, así que lo recuerda hasta que pulses Remove BLE Pairing.

## Para qué sirve en el lab
No necesita cable. Con esto ves si las detecciones que saltan con un «dispositivo HID nuevo por USB» también saltan cuando el teclado llega por Bluetooth.

## Uso
1. Snapshot de la VM, Defender activo.
2. Flipper: Bad USB, eliges el `.txt` de `lab/`, Config, Connection `BLE`.
3. En la VM: Configuración, Bluetooth, Agregar dispositivo, `FlipperLab`. Comprueba que el PIN coincide y acepta en los dos.
4. Lanza el script y apunta si pidió confirmación, si Defender avisó igual que por USB y qué alerta salió.
5. Al acabar: Remove BLE Pairing en el Flipper y quita el dispositivo en Windows.

## Nota
No hace falta ningún módulo: el Flipper de serie ya trae Bluetooth.
