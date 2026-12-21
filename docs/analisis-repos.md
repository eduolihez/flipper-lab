# Análisis de repositorios de GitHub para el Flipper Zero

> Consulta: 2026-12-21 · Alcance: Flipper Zero **sin módulos externos**, uso de aprendizaje y pruebas autorizadas en laboratorio propio, en España.
> Cifras (estrellas, último push, licencia): sacadas por script de `docs/analisis-repos.json` (`docs/flipper-metricas.ps1`). Los veredictos y las notas los han escrito subagentes de lectura.

## Cómo se hizo
- **Descubrimiento:** topics de GitHub (`flipper-zero`, `flipperzero` y variantes, ordenados por estrellas y por actividad), 10 búsquedas por palabras clave y los enlaces de la lista awesome-flipperzero. Resultado: 656 candidatos; 647 siguen accesibles (9 repos ya no existen o han cambiado de nombre).
- **Análisis:** 4 subagentes de solo lectura revisaron unos 60 repos por categoría. **Nada se ha clonado, descargado ni ejecutado.**
- **Hashes de firmware:** los comprobé yo con la API de GitHub (`digest` de cada asset).

## Límites del análisis (leer antes de fiarse)
- La mayoría de veredictos de «MIRAR» marcados «sin verificar» se basan en la descripción del repo y en el nombre, **no en el código**. Solo se leyeron los README de unos 15 repos.
- **No se ha revisado ningún payload** de BadUSB. Antes de cargar uno en la SD, se lee entero.
- Los niveles de riesgo legal son criterio de los subagentes, **no están contrastados con fuente oficial** (CNAF, Código Penal). Eso se hace en la tarea 6 del setup.
- Faltan los releases de varias herramientas (ufbt, pyFlipper, fztea, flipperzero-rs).
- Un push reciente no prueba que un repo sea seguro, solo que está vivo.

## Hallazgos que cambian el plan
1. **Momentum es el menos reciente de los tres.** Su último release (mntm-012) es del 31-12-2025 y su último push es de agosto de 2026. Unleashed publicó 3 releases en diciembre de 2026 (último unlshd-098, 19-12). Que sea más reciente no prueba que sea mejor: no se han comparado funciones ni estabilidad.
2. **Unleashed quita las restricciones de TX por región**, y su README avisa de que ampliar el rango puede dañar el hardware. Además incluye herramientas de riesgo (subbrute, KeeLoq/rolling code, escritura T5577) que chocan con la regla de «no fuerza bruta». Con el oficial en región EU ya se puede emitir en 433/868 MHz (a confirmar en docs.flipper.net), así que no hace falta quitar restricciones. Si se usa Unleashed, la TX se limita a 433,92 y 868 MHz y no se toca el rango.
3. **Momentum y Unleashed publican el SHA-256 de cada asset** en la API de GitHub (los subagentes que dijeron «no visible» solo miraban la página). Sirve para detectar descargas corruptas, no para probar autenticidad (lo publica el mismo autor). Los hashes se anotan en el setup, junto al tag descargado. El firmware oficial se instala con qFlipper y no tiene assets que comprobar.
4. **qFlipper 1.3.3 es de noviembre de 2023.** Es la versión vigente que instala winget, no un error.
5. **Las listas awesome están paradas:** djsime1/awesome-flipperzero, con último push en septiembre de 2024. Sirven de índice histórico.

## Firmware: mi recomendación
| Opción | Cuándo |
|---|---|
| **Oficial 1.5.1** | Base segura y respaldo. Lo más sencillo legalmente. |
| Unleashed unlshd-098 | Solo si quieres más protocolos y el pack de apps de xMasterX, sabiendo que trae herramientas de riesgo. Limitar la TX a 433,92 y 868 MHz. |
| Momentum mntm-012 | Solo si prefieres su interfaz; lleva un año sin release. |

Yo me quedaría con el oficial. Unleashed solo si echas en falta algo concreto. **Decisión tuya.**

## Lista corta para la SD (primera tanda)
Cada recurso va fijado al commit analizado, para poder reproducir el análisis. Al cargar, el firmware se fija al **tag** (oficial 1.5.1, unlshd-098), no al HEAD de la rama. Nada de lo marcado «NO CARGAR».

| Recurso | Rama | Commit | Fecha |
|---|---|---|---|
| flipperdevices/flipperzero-firmware (oficial 1.5.1) | dev | `17eb22ca34c9` | 2026-12-16 |
| DarkFlippers/unleashed-firmware (opcional, unlshd-098) | dev | `06fb21ce3227` | 2026-12-20 |
| flipperdevices/flipper-application-catalog (se instala desde la app móvil, que trae lo último; el commit es solo referencia) | main | `f042e7cc8c6a` | 2026-12-20 |
| flipperdevices/flipperzero-good-faps (solo apps sin hardware) | dev | `6b838dc6ac03` | 2026-11-26 |
| logickworkshop/Flipper-IRDB (carpeta infrared, CC0) | main | `1bb0dc24d56e` | 2026-12-08 |
| jamisonderek/flipper-zero-tutorials (solo lectura, no va a la SD) | main | `2aeac9189f6e` | 2026-03-31 |
| DarkFlippers/Multi_Fuzzer (no ahora: no tienes lectores propios) | dev | `4a91b5be7bf7` | 2026-07-21 |

**BadUSB (solo para el laboratorio con VM, tras leer cada script):**
- aleff-github/my-flipper-shits (rama `hello`, `fbebb9f0e414`, 2026-10-06): primera opción; elegir payloads sin exfiltración ni cambios en el antivirus.
- FalsePhilosopher/badusb (`10806d9921c8`, 2026-03-08): solo carpetas recon, general e incident_response.
- beigeworm/BadUSB-Files-For-FlipperZero (`46a07f11cc1b`, 2026-07-18): recon, bromas y Detect-and-Protect; su README documenta qué bloquea Defender.

## Qué no cargar nunca (y por qué)
- **Inhibidores (jammers):** SHUR1K-N/Flipper-Zero-Sub-GHz-Jamming-Files, RocketGod-git/flipper-zero-rf-jammer y emoisemo/FLIPPER-JAMM. Emitir es ilegal.
- **Fuerza bruta y claves de accesos ajenos:** flipperzero-bruteforce, gate-bruteforce, t119bruteforcer, pagger, touchtunes, Flipper-Starnew y las claves de intercom de flipperzero-goodies.
- **Backdoors y exfiltradores:** Drew-Alleman/powershell-backdoor-generator, Flipper-Zero-BadUSB de I-Am-Jakoby (enlaces a scripts remotos del autor), y los repos que los subagentes localizaron solo por nombre y descripción, sin abrirlos y sin anotar propietario (hay que buscarlos antes de nada): BadUSB_passStealer, wifi_passwords, Flipper-WiFi-Grabber, Windows-Credential-Dumper, trash_panda_usb, wifi-credential-exfil y Windows_Exfil.
- **Mod de vehículos:** hypery11/flipper-tesla-fsd.
- **Firmwares con plugins sin revisar:** RogueMaster/flipperzero-firmware-wPlugins.

## Qué necesita módulo (descartado por tu decisión)
zacharyweiss/magspoof_flipper, MatthewKuKanich/CAN_Commander y mcore1976/cc1101-tool. También quedan fuera ESP32Marauder y los repos de WiFi/NRF24.

## Cómo usar este informe en el laboratorio BadUSB
- **Antes de enchufar:** snapshot de la VM y filtro USB/passthrough del hipervisor que capture el Flipper para la VM. Si no, teclea en el PC de verdad.
- **Teclado:** configurar la distribución es-ES en cada script; Unleashed 098 da error si falta el layout.
- **Red:** «sin red» deja ciega la protección en la nube de Defender (el resultado no vale) y rompe los payloads que descargan scripts. Dos modos: *sin cloud* (sin red, resultados etiquetados así) o red solo de salida hacia un sumidero propio. Nada de red hacia servicios de terceros.
- VM sin datos ni credenciales reales; Defender activo.
- **Descargas remotas:** si un payload baja código (bit.ly, webhooks de Discord o Telegram), se revisa cada URL y se fija su hash, o no se usa.
- **Dos niveles:** nivel 1, payloads de reconocimiento (lo que cubre la lista corta); nivel 2, payloads «malos» solo en VM sin red ni credenciales, para generar telemetría real. El nivel 2 es decisión tuya.
- Muchos payloads de 2022-2024 estarán ya detectados o rotos en Windows 11 actual (no probado). Eso es justo lo que mide el laboratorio.
- Cada prueba anota: payload, detección sí/no, qué alerta salió y la regla de detección (Sigma) que se podría escribir.

## Marco legal (a verificar en fuente oficial)
Pendiente de contrastar con BOE y CNAF, no se da como hecho: Ley 11/2022 General de Telecomunicaciones (inhibidores: tenencia y uso), arts. 197 bis/ter y 264 ter del Código Penal (accesos y herramientas) y el CNAF (Orden ETD/1449/2021) para bandas y potencias. Hasta entonces, regla práctica: solo mandos y tarjetas propios, nada de inhibir, sin sistemas de terceros.

## Huecos del informe
Sin ficha: qFlipper y la app iOS, docs.flipper.net (tabla de regiones), diccionarios MIFARE/mfkey, BLE spam (útil para detección en un SOC) y reglas Sigma para los payloads. Antes de flashear, backup de la SD y del Flipper.

## Resultado del análisis
63 repos con ficha: MIRAR: 36 · CARGAR: 5 · NO CARGAR: 15 · NECESITA MÓDULO: 5 · DESCARTAR: 2. DESCARTAR = irrelevante o redundante; NO CARGAR = peligroso o ilegal.

## FIRMWARES Y HERRAMIENTAS

| Repo | Estrellas | Último push | Licencia | Veredicto | Nota |
|---|---|---|---|---|---|
| [DarkFlippers/unleashed-firmware](https://github.com/DarkFlippers/unleashed-firmware) | 23104 | 2026-12-20 | GPL-3.0 | **MIRAR** | Firmware custom más activo (3 releases en diciembre). Quita las restricciones de TX por región. Hashes SHA-256 visibles en la API de GitHub. |
| [flipperdevices/flipperzero-firmware](https://github.com/flipperdevices/flipperzero-firmware) | 17225 | 2026-12-16 | GPL-3.0 | **CARGAR** | Oficial 1.5.1 (15-10-2026). Base segura y respaldo; se instala con qFlipper. |
| [Next-Flip/Momentum-Firmware](https://github.com/Next-Flip/Momentum-Firmware) | 9529 | 2026-08-18 | GPL-3.0 | **MIRAR** | Último release mntm-012 del 31-12-2025 (hace un año); último push en agosto. Hashes SHA-256 visibles en la API. Cómodo, pero con menos mantenimiento. |
| [RogueMaster/flipperzero-firmware-wPlugins](https://github.com/RogueMaster/flipperzero-firmware-wPlugins) | 6513 | 2026-12-18 | GPL-3.0 | **NO CARGAR** | Fork con muchos plugins sin revisar; añade frecuencias por defecto. No para empezar. |
| [flipperdevices/Flipper-Android-App](https://github.com/flipperdevices/Flipper-Android-App) | 2406 | 2026-11-25 | MIT | **CARGAR** | App móvil oficial. |
| [flipperdevices/flipperzero-ufbt](https://github.com/flipperdevices/flipperzero-ufbt) | 1159 | 2026-01-29 | GPL-3.0 | **MIRAR** | Compilar apps propias. Solo si quieres programar. |
| [wh00hw/pyFlipper](https://github.com/wh00hw/pyFlipper) | 450 | 2026-07-17 | MIT | **MIRAR** | Automatizar por CLI en Python. Sin verificar el contenido. |
| [jon4hz/fztea](https://github.com/jon4hz/fztea) | 407 | 2026-02-23 | MIT | **MIRAR** | Control desde terminal. Sin verificar el contenido. |
| [flipperzero-rs/flipperzero-rs](https://github.com/flipperzero-rs/flipperzero-rs) | 704 | 2026-10-29 | MIT | **MIRAR** | Apps en Rust. Solo si te interesa. |
| [Jeremiznoo/FlipperDroid](https://github.com/Jeremiznoo/FlipperDroid) | 626 | 2026-07-22 | MIT | **NO CARGAR** | APK de terceros sin revisar; emula el Flipper en el móvil, no usa el tuyo. |

## APPS Y CATÁLOGOS

| Repo | Estrellas | Último push | Licencia | Veredicto | Nota |
|---|---|---|---|---|---|
| [flipperdevices/flipper-application-catalog](https://github.com/flipperdevices/flipper-application-catalog) | 1259 | 2026-12-20 | sin licencia | **CARGAR** | Vía oficial y más segura para instalar apps (compiladas por el espejo oficial). |
| [flipperdevices/flipperzero-good-faps](https://github.com/flipperdevices/flipperzero-good-faps) | 498 | 2026-11-26 | GPL-3.0 | **CARGAR** | Apps oficiales. Cargar solo las que no piden hardware (avr_isp, dap_link, air_mouse y similares quedan fuera). |
| [jamisonderek/flipper-zero-tutorials](https://github.com/jamisonderek/flipper-zero-tutorials) | 1517 | 2026-03-31 | MIT | **MIRAR** | Tutoriales y ejemplos para aprender (JS, GPIO, NFC, Sub-GHz). Sin verificar el README. |
| [xMasterX/all-the-plugins](https://github.com/xMasterX/all-the-plugins) | 1618 | 2026-12-20 | GPL-3.0 | **MIRAR** | Pack de apps compilado para Unleashed; solo tiene sentido con ese firmware. Binarios masivos, cargar solo los que uses. |
| [akopachov/flipper-zero_authenticator](https://github.com/akopachov/flipper-zero_authenticator) | 675 | 2026-10-12 | GPL-3.0 | **MIRAR** | TOTP en la SD. Si lo usas, mejor desde el catálogo y con cuidado con los backups (guarda secretos). |
| [DarkFlippers/Multi_Fuzzer](https://github.com/DarkFlippers/Multi_Fuzzer) | 390 | 2026-07-21 | MIT | **MIRAR** | Pruebas de lectores iButton/125 kHz. Solo con lectores propios. Sin verificar el código. |
| [DarkFlippers/flipperzero-subbrute](https://github.com/DarkFlippers/flipperzero-subbrute) | 957 | 2026-10-22 | MIT | **MIRAR** | Fuerza bruta Sub-GHz. Solo con mandos propios y fuera de las bandas prohibidas; riesgo legal alto fuera de eso. |
| [evilpete/flipper_toolbox](https://github.com/evilpete/flipper_toolbox) | 980 | 2025-02-22 | BSD-3-Clause | **MIRAR** | Scripts para generar ficheros. Sin verificar. |
| [k3yomi/Wall-of-Flippers](https://github.com/k3yomi/Wall-of-Flippers) | 1063 | 2026-09-21 | MIT | **MIRAR** | Detecta Flippers por BLE. Sin verificar. |
| [H4ckd4ddy/flipperzero-sentry-safe-plugin](https://github.com/H4ckd4ddy/flipperzero-sentry-safe-plugin) | 583 | 2025-07-11 | MIT | **NECESITA MÓDULO** | Solo con cajas propias. Sin verificar. |
| [zacharyweiss/magspoof_flipper](https://github.com/zacharyweiss/magspoof_flipper) | 749 | 2025-04-02 | MIT | **NECESITA MÓDULO** | Requiere hardware MagSpoof. Riesgo legal alto con tarjetas ajenas. |
| [kbembedded/Flipper-Zero-Game-Boy-Pokemon-Trading](https://github.com/kbembedded/Flipper-Zero-Game-Boy-Pokemon-Trading) | 392 | 2026-11-10 | MIT | **NECESITA MÓDULO** | Ocio; necesita un cable link de Game Boy. |
| [Kuronons/FZ_graphics](https://github.com/Kuronons/FZ_graphics) | 589 | 2026-12-06 | CC0-1.0 | **MIRAR** | Personalización (animaciones, perfil). Bajo riesgo, sin verificar. |
| [nortakales/flipper-zero-tonies](https://github.com/nortakales/flipper-zero-tonies) | 687 | 2026-12-18 | sin licencia | **MIRAR** | Ficheros NFC de Tonies. Bajo riesgo. |
| [djsime1/awesome-flipperzero](https://github.com/djsime1/awesome-flipperzero) | 24964 | 2024-09-27 | CC0-1.0 | **MIRAR** | Mejor lista de referencia, pero parada desde 2024-09. Úsala como índice, no como fuente de verdad. |
| [RogueMaster/awesome-flipperzero-withModules](https://github.com/RogueMaster/awesome-flipperzero-withModules) | 2081 | 2026-12-15 | CC0-1.0 | **MIRAR** | Fork más vivo de la lista, con sesgo a RogueMaster y a módulos. |
| [Correia-jpv/fucking-awesome-flipperzero](https://github.com/Correia-jpv/fucking-awesome-flipperzero) | 421 | 2026-11-16 | CC0-1.0 | **DESCARTAR** | Réplica de djsime1; no aporta nada. |

## IR, SUB-GHZ Y FRECUENCIAS

| Repo | Estrellas | Último push | Licencia | Veredicto | Nota |
|---|---|---|---|---|---|
| [logickworkshop/Flipper-IRDB](https://github.com/logickworkshop/Flipper-IRDB) | 2601 | 2026-12-08 | CC0-1.0 | **CARGAR** | Base de datos IR, CC0, activa. Lo mejor de esta categoría. |
| [UberGuidoZ/Flipper](https://github.com/UberGuidoZ/Flipper) | 18001 | 2026-12-16 | GPL-3.0 | **MIRAR** | Volcado mixto propio y de terceros. Cargar solo la carpeta IR. No se vio qué hay en su Sub-GHz. |
| [Zero-Sploit/FlipperZero-Subghz-DB](https://github.com/Zero-Sploit/FlipperZero-Subghz-DB) | 1598 | 2025-04-22 | sin licencia | **MIRAR** | 13.717 capturas .sub de terceros sin licencia clara; no volcar entero. |
| [iodn/android-ir-blaster](https://github.com/iodn/android-ir-blaster) | 671 | 2026-11-21 | GPL-3.0 | **MIRAR** | App Android que importa tus .ir. Útil solo si tu móvil tiene emisor IR. |
| [tobiabocchi/flipperzero-bruteforce](https://github.com/tobiabocchi/flipperzero-bruteforce) | 2587 | 2024-07-12 | sin licencia | **NO CARGAR** | Genera ficheros de fuerza bruta de accesos (garajes, barreras). |
| [SHUR1K-N/Flipper-Zero-Sub-GHz-Jamming-Files](https://github.com/SHUR1K-N/Flipper-Zero-Sub-GHz-Jamming-Files) | 2463 | 2024-09-19 | sin licencia | **NO CARGAR** | Ficheros de inhibición. Ilegal emitir. |
| [RocketGod-git/flipper-zero-rf-jammer](https://github.com/RocketGod-git/flipper-zero-rf-jammer) | 839 | 2026-12-20 | GPL-3.0 | **NO CARGAR** | App inhibidora. |
| [emoisemo/FLIPPER-JAMM](https://github.com/emoisemo/FLIPPER-JAMM) | 434 | 2023-01-18 | sin licencia | **NO CARGAR** | Ficheros de inhibición. |
| [meoker/pagger](https://github.com/meoker/pagger) | 400 | 2023-02-16 | sin licencia | **NO CARGAR** | Generadores para buscas de locales ajenos. |
| [xb8/t119bruteforcer](https://github.com/xb8/t119bruteforcer) | 740 | 2022-08-12 | sin licencia | **NO CARGAR** | Fuerza bruta de buscas de terceros. |
| [jimilinuxguy/flipperzero-touchtunes](https://github.com/jimilinuxguy/flipperzero-touchtunes) | 739 | 2022-05-19 | GPL-3.0 | **NO CARGAR** | Control de máquinas ajenas. |
| [Hong5489/flipperzero-gate-bruteforce](https://github.com/Hong5489/flipperzero-gate-bruteforce) | 707 | 2022-10-22 | sin licencia | **NO CARGAR** | Fuerza bruta de mandos de barrera. |
| [wetox-team/flipperzero-goodies](https://github.com/wetox-team/flipperzero-goodies) | 1451 | 2025-10-17 | MIT | **NO CARGAR** | Incluye claves de porteros automáticos ajenos. Repo no abierto. |
| [glutesha/Flipper-Starnew](https://github.com/glutesha/Flipper-Starnew) | 593 | 2023-12-11 | sin licencia | **NO CARGAR** | Claves universales y de servicio de terceros. |
| [hypery11/flipper-tesla-fsd](https://github.com/hypery11/flipper-tesla-fsd) | 2011 | 2026-11-24 | NOASSERTION | **NO CARGAR** | Modifica un vehículo; necesita módulo. |
| [MatthewKuKanich/CAN_Commander](https://github.com/MatthewKuKanich/CAN_Commander) | 1110 | 2026-11-15 | sin licencia | **NECESITA MÓDULO** | Bus CAN; sin módulo no sirve. |
| [mcore1976/cc1101-tool](https://github.com/mcore1976/cc1101-tool) | 493 | 2025-12-23 | sin licencia | **NECESITA MÓDULO** | No es app del Flipper; incluye jamming y replay. |

## NFC, RFID Y BADUSB

| Repo | Estrellas | Último push | Licencia | Veredicto | Nota |
|---|---|---|---|---|---|
| [aleff-github/my-flipper-shits](https://github.com/aleff-github/my-flipper-shits) | 1941 | 2026-11-05 | GPL-3.0 | **MIRAR** | 92 payloads documentados (Windows, Linux, iOS, macOS). Elegir solo los que no exfiltran ni modifican el antivirus. Primera opción para el laboratorio. |
| [FalsePhilosopher/badusb](https://github.com/FalsePhilosopher/badusb) | 2084 | 2026-12-01 | NOASSERTION | **MIRAR** | Biblioteca por categorías; usar solo recon, general e incident_response (hay carpetas destructivas y de ransomware). |
| [beigeworm/BadUSB-Files-For-FlipperZero](https://github.com/beigeworm/BadUSB-Files-For-FlipperZero) | 1395 | 2026-07-18 | MIT | **MIRAR** | Más de 60 payloads de PowerShell. Solo recon, bromas y Detect-and-Protect. Exfiltración, C2 y stealers quedan fuera. Su README documenta qué bloquea Defender, útil para el laboratorio. |
| [SeenKid/flipper-zero-bad-usb](https://github.com/SeenKid/flipper-zero-bad-usb) | 719 | 2026-06-21 | MIT | **MIRAR** | Revisar cada script; el README avisa de que el antivirus bloquea partes. |
| [FalsePhilosopher/BadUSB-Playground](https://github.com/FalsePhilosopher/BadUSB-Playground) | 711 | 2026-12-01 | sin licencia | **MIRAR** | Sin verificar. |
| [bst04/payloads_flipperZero](https://github.com/bst04/payloads_flipperZero) | 410 | 2026-03-16 | GPL-3.0 | **MIRAR** | Sin verificar. |
| [UndedInside/DuckyScriptPayloads](https://github.com/UndedInside/DuckyScriptPayloads) | 386 | 2026-06-10 | sin licencia | **MIRAR** | Sin verificar. |
| [Mr-Proxy-source/BadUSB-Payloads](https://github.com/Mr-Proxy-source/BadUSB-Payloads) | 388 | 2026-02-28 | sin licencia | **MIRAR** | Sin verificar. |
| [grugnoymeme/flipperzero-badUSB](https://github.com/grugnoymeme/flipperzero-badUSB) | 406 | 2025-06-17 | MIT | **MIRAR** | Sin verificar. |
| [MarkCyber/BadUSB](https://github.com/MarkCyber/BadUSB) | 418 | 2025-03-20 | sin licencia | **MIRAR** | Sin verificar. |
| [jkctech/Flipper-Zero-Scripts](https://github.com/jkctech/Flipper-Zero-Scripts) | 741 | 2024-05-29 | sin licencia | **MIRAR** | Sin verificar; última actividad en 2024. |
| [SHUR1K-N/Flipper-Zero-BadKB-Files](https://github.com/SHUR1K-N/Flipper-Zero-BadKB-Files) | 691 | 2024-08-30 | sin licencia | **MIRAR** | Sin verificar; última actividad en 2024. |
| [I-Am-Jakoby/Flipper-Zero-BadUSB](https://github.com/I-Am-Jakoby/Flipper-Zero-BadUSB) | 7298 | 2024-06-15 | sin licencia | **NO CARGAR** | Exfiltra a servicios del autor y usa enlaces cortos a scripts remotos. Probablemente obsoleto. |
| [I-Am-Jakoby/PowerShell-for-Hackers](https://github.com/I-Am-Jakoby/PowerShell-for-Hackers) | 1551 | 2024-06-16 | sin licencia | **MIRAR** | Solo leer o usar en una VM; sin verificar. |
| [Drew-Alleman/powershell-backdoor-generator](https://github.com/Drew-Alleman/powershell-backdoor-generator) | 422 | 2023-06-19 | Apache-2.0 | **NO CARGAR** | Backdoor con ofuscación y evasión de antivirus. |
| [narstybits/MacOS-DuckyScripts](https://github.com/narstybits/MacOS-DuckyScripts) | 531 | 2024-06-22 | sin licencia | **DESCARTAR** | Solo macOS; no aplica a tu laboratorio. |
| [nocomp/Flipper_Zero_Badusb_hack5_payloads](https://github.com/nocomp/Flipper_Zero_Badusb_hack5_payloads) | 1365 | 2023-04-13 | sin licencia | **MIRAR** | Probablemente obsoleto (2023); sin verificar. |
| [Gioman101/FlipperAmiibo](https://github.com/Gioman101/FlipperAmiibo) | 3700 | 2024-08-15 | sin licencia | **MIRAR** | Ficheros NFC de Amiibo. Inocuo, poco valor defensivo. |
| [w0lfzk1n/Flipper-Zero-NFC-Trolls](https://github.com/w0lfzk1n/Flipper-Zero-NFC-Trolls) | 737 | 2024-05-31 | sin licencia | **MIRAR** | Bajo valor. |




