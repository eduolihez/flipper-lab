# SD lista para volver al Flipper (2026-12-21)

Firmware: Unleashed `unlshd-098` (API 88.39). Todo lo de abajo está hecho en una copia en el PC. La SD física sigue igual que estaba.

- Copia de trabajo, ya preparada: `E:\Backups\flipper-sd-listo\` (25.567 ficheros, 1.290 MB).
- Backup de la SD tal cual estaba, sin tocar: `E:\Backups\flipper-sd-2026-12-21\` (25.564 ficheros, 1.353.091.693 bytes).

## Qué cambia respecto a la SD

| Zona | Cambio |
|---|---|
| `badusb/lab/` | Nuevo. Los 4 payloads de `badusb/` del repo, idénticos byte a byte (comprobado con SHA-256). |
| `badusb/` de terceros | Los 118 payloads de `Windows`, `Linux`, `Android`, `OSX`, `iOS` e `iPhone_Badusb` pasan a `_archivo/2026-12-21/badusb/`. La revisión está en `payloads-revision.md`. |
| `badusb/examples/` y `badusb/assets/` | Se quedan. Son los 8 ejemplos oficiales del firmware y los layouts. |
| Bluetooth | `.badusb.settings` con `ble_name: FlipperLab`. Archivados `.badkb.settings`, `.badusb1.settings`, `.badusb.settings.bak`, `badkb/` y `badbt/`: eran de otro firmware, la 098 no los lee y hacían pasar el Flipper por `JBL_4582` o `Control Opiron` con el VID USB de Logitech (046D). |
| Sub-GHz | Sin cambios. `subghz/assets/extend_range.txt` se queda como decidí (`ignore_default_tx_region: true`), aunque la 098 no lo lee: ningún fichero de su código lo nombra. El rango lo decide `dangerous_settings`, que sigue en `false`. |

## Comprobado
- Apps: las 112 `.fap` son compatibles con la API 88.39 (leída la sección `.fapmeta` de cada una).
- `favorites.txt` está vacío. NFC no tiene diccionario de usuario. `sam.txt` y `.blackjack.settings` son de apps y no hacen nada raro.
- Sub-GHz: con `dangerous_settings: false`, la 098 solo transmite en 300-350, 387-467,75 y 779-928 MHz. Ese es el rango del chip y del firmware, no el legal. En España, la banda de uso libre de los mandos de 433 MHz es 433,05-434,79 MHz y hay otra en 868 MHz ([informe de vigilancia de telemandos 2024 del Ministerio](https://avance.digital.gob.es/equipos-telecomunicacion/Documents/Informe-Campana-Vigilancia-Telemandos-2024.pdf)). Las condiciones exactas están en el CNAF (notas UN-30 y UN-39). Que el firmware deje transmitir en 315 MHz no quiere decir que aquí se pueda.

## Pendiente antes de tocar la SD
`chkdsk D:` en solo lectura encontró daños en los directorios de la SD: 988 avisos. Se concentran en `_archivo/2026-12-21/infrared/_Converted_` (356), `_archivo/2026-12-21/subghz/TouchTunes` (282), `_archivo/2026-12-21/subghz/Gates` (53), `update/scripts` (24) y varias animaciones de `asset_packs`. Al hacer el backup, todos los ficheros se leyeron bien.

Por eso no conviene copiar encima. El plan para volcarla:
1. Formatear la SD desde el Flipper (Settings, Storage, Format SD).
2. Copiar `E:\Backups\flipper-sd-listo\` a la SD, sin `_archivo/` (16.592 ficheros, 216 MB, el 65 % de todos). El archivo se queda en el PC, en la copia de trabajo y en el backup.
3. Pasar `chkdsk` en solo lectura otra vez y comparar recuento y bytes con la copia.
