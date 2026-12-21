# Orden de la SD (2026-12-21)

Antes: 5.710 carpetas y 25.636 ficheros. Después: 5.695 carpetas y 25.564 ficheros. La diferencia (72 ficheros) son exactamente los borrados de abajo. Fotos del árbol: `recursos/sd-tree-antes.txt` y `recursos/sd-tree-despues.txt` (carpeta ignorada por git).

## Archivado (movido, no borrado)
Todo en `/ext/_archivo/2026-12-21/<ruta original>`. Recuentos de ficheros verificados contra la foto previa.

| Carpeta original | Ficheros |
|---|---|
| subghz/Jamming | 1 |
| subghz/Gates | 996 |
| subghz/Garages | 176 |
| subghz/Vehicles | 45 |
| subghz/TouchTunes | 8.201 |
| subghz/Training_Collars | 68 |
| subghz/Handicap | 8 |
| subghz/Roadblock_bollards | 2 |
| subplaylist/CAME_12Bit_BF y Tesla | 10 y 2 |
| infrared/_Converted_ | 6.949 |

**Deshacer:** mover la carpeta de vuelta (en la SD montada en el PC, `Move-Item` de `_archivo\2026-12-21\<ruta>` a `<ruta>`).

## Borrado (irreversible, aprobado por Edu)
- `update/`: 9 paquetes viejos (0.97.1, 1.0.1, mntm-007, unlshd-066e, 078, 083e, 089e, XFW-0052, XFW-0053). Quedan `f7-update-unlshd-098` y `scripts`.
- `/ext/.tmp/` (5 ficheros de apps de iOS/Android sueltos).
- `/ext/stress_test` (1 KB, resto de una prueba).
- Carpetas vacías: `infrared/remote`, `ibutton`, `subghz_remote`, `thanks_jimilinuxguy`, `Pagger-Generator`, `Jimi-Cust-Buttons`.

## Decisiones
- `asset_packs/` y `.config/xtreme_*` se quedan: `xtreme_settings.txt` apunta al pack «WatchDogs», que no existe, y no se puede comprobar si la 098 lo lee.
- No se toca nada de sistema, `u2f/`, `apps_data/totp` ni `apps_data/flipbip`.
- `subghz/assets/extend_range.txt` sin cambios.

## Incidente
Mover carpetas grandes con `storage rename` por USB colgó el Flipper (reinicio por crash) y dejó un fichero a 0 bytes en la copia parcial de Gates. El origen estaba íntegro. Se descartó la copia parcial y se movió desde la SD montada en el PC. Regla: carpetas de cientos de ficheros, desde el PC, no por CLI serie.