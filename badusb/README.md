# BadUSB: payloads propios

Para la VM de laboratorio (snapshot, sin datos reales, Defender activo). En la SD van en `/ext/badusb/lab/` y son exactamente estos ficheros.

Reglas que cumplen todos:
- Solo ASCII y sin teclas muertas del teclado español (`^`, `` ` ``, `´`, `¨`, `~`). Con el layout es-ES se combinan con la letra siguiente y el comando sale roto.
- Layout `es-ES`, ya guardado en `/ext/badusb/.badusb.settings`.
- Solo enseñan información en pantalla. No usan la red, no crean ficheros, no tocan el sistema y no sacan credenciales. Por eso `Show_WiFi_Passwords` se quedó archivado aunque solo muestre en pantalla: enseña contraseñas.
- Sirven para generar telemetría y ver qué detecta Defender.

| Fichero | Qué hace |
|---|---|
| `hello_lab.txt` | Prueba de teclado: escribe una frase y pulsa Enter. |
| `recon_whoami.txt` | Abre `cmd` y muestra usuario, equipo y SO (`whoami /all`, `systeminfo`). |
| `recon_defender_status.txt` | Abre PowerShell y consulta el estado de Defender (`Get-MpComputerStatus`). |
| `recon_usb_devices.txt` | Abre PowerShell y lista los USB conectados. El Flipper sale como teclado. Adaptado de Get-Connected-USBs (atomiczsec) para que no guarde nada en disco. |

## Uso
1. Snapshot de la VM.
2. Flipper: Bad USB, eliges el `.txt` de `lab/`, Config, Connection `USB`.
3. Apunta el payload, si Defender avisó y qué alerta salió.

## Por Bluetooth
Mismo script, con Connection `BLE`. Lo tienes en `../badbt/README.md`.
