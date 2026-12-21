# BadUSB — payloads propios

Para la VM de laboratorio (snapshot, sin datos reales, Defender activo). Todos:
- Solo ASCII, sin acentos ni símbolos raros (evita roturas de layout).
- Layout `es-ES` elegido en la app antes de ejecutar.
- Solo muestran información en pantalla: nada de red, nada de ficheros, nada que borre o modifique el sistema.
- Pensados para generar telemetría y ver qué detecta Defender, no para causar daño.

| Fichero | Qué hace |
|---|---|
| `hello_lab.txt` | Prueba de teclado: escribe una frase y pulsa Enter. |
| `recon_whoami.txt` | Abre `cmd` y muestra usuario, equipo y SO (`whoami /all`, `systeminfo`). |
| `recon_defender_status.txt` | Abre PowerShell y consulta el estado de Defender (`Get-MpComputerStatus`). |

## Uso
1. Snapshot de la VM.
2. En la app Bad USB del Flipper: layout `es-ES`, target `USB`.
3. Anota en `docs/sd-orden.md` o en una nota aparte: payload, si Defender avisó, qué alerta salió.

## BadBT (mismo payload, por Bluetooth)
En Unleashed, la misma app admite target `Bluetooth` (BadKB/BLE) en vez de `USB`: empareja el Flipper como teclado Bluetooth con la VM y ejecuta el mismo `.txt`, sin cambiar nada del script. Sirve para comparar si las reglas de detección que disparan por USB (dispositivo HID nuevo) también disparan al llegar por BLE. Ver `../badbt/README.md`.
