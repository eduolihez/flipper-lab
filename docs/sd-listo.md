# SD lista, de vuelta en el Flipper (2026-12-21 a 2026-12-22)

Firmware: Unleashed `unlshd-098` (API 88.39).

- Copia de trabajo: `E:\Backups\flipper-sd-listo\` (25.567 ficheros, 1.290 MB).
- Backup de la SD tal cual estaba antes de tocar nada: `E:\Backups\flipper-sd-2026-12-21\` (25.564 ficheros, 1.353.091.693 bytes).
- SD física: formateada desde el propio Flipper (Settings, Storage, Format SD) y con la copia ya volcada, sin `_archivo/`.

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

## El problema que hubo y cómo se resolvió
Antes de tocar nada, `chkdsk D:` en solo lectura encontró 988 avisos de directorios dañados, casi todos dentro de `_archivo/2026-12-21/` (`infrared/_Converted_` 356, `subghz/TouchTunes` 282, `subghz/Gates` 53) y en `update/scripts` (24). Al hacer el backup todos los ficheros se leyeron bien, pero copiar encima de un sistema de archivos dañado no era buena idea.

Por eso se formateó la SD desde el Flipper (no desde el PC) y se volcó la copia limpia sin `_archivo/`: queda en el PC, en la copia de trabajo y en el backup, y así la SD lleva solo los 8.975 ficheros activos en vez de los 25.567 totales. Tras el volcado, origen y destino coinciden en número de ficheros, y `chkdsk D:` ya no encuentra ningún error.
