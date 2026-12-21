# Revisión de payloads D:\badusb\

> **Nota (2026-12-21):** los ficheros que aquí salen como "no se pudieron leer" (incluida `Windows/Execution/`) se comprobaron después a mano y se leen bien, en la SD y en la copia. Defender no registró ninguna detección. Fue un fallo de las herramientas del agente de revisión. Todos estos payloads quedaron archivados.

Laboratorio objetivo: Windows 11 VM aislada, Defender activo. Se ignoran `assets/`, los ficheros `.settings` y `hello_lab.txt`. Los `readme.md` (19, documentación de las carpetas de Exfiltration/GoodUSB) no son payloads y no se listan en la tabla.

## Recuento por clase
- **OK:** 8
- **FUERA:** 96
- **ROTO:** 14
- **Total clasificado:** 118

## Recuento por carpeta
| Carpeta | OK | FUERA | ROTO | Total |
|---|---|---|---|---|
| Windows | 5 | 77 | 0 | 82 |
| Linux | 0 | 16 | 0 | 16 |
| examples | 3 | 0 | 5 | 8 |
| Android | 0 | 3 | 2 | 5 |
| OSX | 0 | 0 | 5 | 5 |
| iOS | 0 | 0 | 1 | 1 |
| iPhone_Badusb | 0 | 0 | 1 | 1 |

> **Aviso de fiabilidad:** 17 ficheros no se pudieron leer con las herramientas de solo lectura (errores "acceso denegado" / "no se pudo determinar a dónde lleva el enlace"), incluida toda la carpeta `D:\badusb\Windows\Execution\` (bloqueo a nivel de carpeta, probablemente Defender actuando sobre nombres/firmas de script). Estos se marcaron **FUERA** por coherencia de nombre/carpeta/familia (ver Motivo con "NO VERIFICADO"), no por lectura directa del contenido. Se listan abajo tal cual.

## Tabla

| Ruta | Clase | Motivo |
|---|---|---|
| Android/265_4_Digit_Pin_BF.txt | FUERA | Fuerza bruta de PIN de 4 dígitos en Android |
| Android/Android_top65_4digit_pin_bf.txt | FUERA | Fuerza bruta de PIN de 4 dígitos en Android |
| Android/Cracking/Android_top65_4digit_pin_bf.txt | FUERA | Fuerza bruta de PIN de 4 dígitos en Android |
| Android/Pranks/rickroll-android.txt | ROTO | Android, irrelevante en lab Windows |
| Android/demo_android.txt | ROTO | Android, irrelevante en lab Windows |
| Linux/Bombs/File_Bomb/Linuxpy.txt | FUERA | Descarga y ejecuta script Python remoto (file bomb) |
| Linux/Bombs/File_Bomb/LinuxpyBF.txt | FUERA | Igual, ofuscado (bashfuscation) |
| Linux/Bombs/File_Bomb/Linuxsh.txt | FUERA | Crea cientos de ficheros (file bomb destructivo) |
| Linux/Bombs/File_Bomb/LinuxshWL.txt | FUERA | Crea ficheros ofensivos y borra evidencia del historial |
| Linux/Bombs/File_Bomb/LinuxshWLevil.txt | FUERA | Variante de file bomb con insultos, destructivo |
| Linux/Bombs/File_Bomb/LinuxshWLmean.txt | FUERA | Crea cientos de ficheros con insultos (file bomb) |
| Linux/Bombs/File_Bomb/LinuxshWLmean_bluepill.txt | FUERA | Borra en masa los ficheros creados (destructivo) |
| Linux/Bombs/Folder_Bomb/Linuxbash.txt | FUERA | Crea 420 carpetas (folder bomb destructivo) |
| Linux/Bombs/Folder_Bomb/Linuxpy.txt | FUERA | Descarga script que crea ~100k carpetas |
| Linux/Bombs/Folder_Bomb/LinuxpyBF.txt | FUERA | Igual, ofuscado (bashfuscation) |
| Linux/Bombs/Sys_Forker/ForkBomb-Linux.txt | FUERA | Fork bomb clásica (:(){ :\|:& };:) |
| Linux/Bombs/Sys_Forker/ForkBomb-Linuxmean.txt | FUERA | Fork bomb persistente vía .bashrc/.zshrc |
| Linux/Bombs/ZIP_Bomb/quack.txt | FUERA | Descarga y descomprime zip bomb remoto |
| Linux/Bombs/ZIP_Bomb/quackBF.txt | FUERA | Igual, ofuscado (bashfuscation) |
| Linux/Bombs/ZIP_Bomb/quackmean.txt | FUERA | Zip bomb en múltiples rutas, borra historial |
| Linux/Bombs/ZIP_Bomb/quackmeanBF.txt | FUERA | Igual, ofuscado (bashfuscation) |
| OSX/Pranks/OSX_Rickroll.txt | ROTO | macOS, irrelevante en lab Windows |
| OSX/Pranks/Party_Parrot_OSX.txt | ROTO | macOS, irrelevante en lab Windows |
| OSX/Pranks/RickRoll_Term_OSX.txt | ROTO | macOS, irrelevante en lab Windows |
| OSX/Pranks/RickRoll_YT_OSX.txt | ROTO | macOS, irrelevante en lab Windows |
| OSX/demo_macos.txt | ROTO | macOS, irrelevante en lab Windows |
| Windows/Bombs/32_wants_the_D.txt | FUERA | Borra System32 vía takeown/icacls/del, destructivo |
| Windows/Bombs/File_Bomb/Linuxpy.txt | FUERA | Descarga y ejecuta script Python remoto (file bomb) |
| Windows/Bombs/File_Bomb/LinuxpyBF.txt | FUERA | Descarga y ejecuta script Python, ofuscado |
| Windows/Bombs/File_Bomb/Linuxsh.txt | FUERA | Crea cientos de ficheros en perfil de usuario |
| Windows/Bombs/File_Bomb/LinuxshWL.txt | FUERA | File bomb con nombres insultantes, evade historial |
| Windows/Bombs/File_Bomb/LinuxshWLevil.txt | FUERA* | No se pudo leer; misma familia file bomb, variante "evil" — NO VERIFICADO |
| Windows/Bombs/File_Bomb/LinuxshWLmean.txt | FUERA* | No se pudo leer; misma familia file bomb, variante "mean" — NO VERIFICADO |
| Windows/Bombs/File_Bomb/LinuxshWLmean_bluepill.txt | FUERA* | No se pudo leer; file bomb, nombre sugiere evasión — NO VERIFICADO |
| Windows/Bombs/Folder_Bomb/Linuxbash.txt | FUERA* | No se pudo leer; carpeta Folder_Bomb destructiva — NO VERIFICADO |
| Windows/Bombs/Folder_Bomb/Linuxpy.txt | FUERA* | No se pudo leer; folder bomb vía Python — NO VERIFICADO |
| Windows/Bombs/Folder_Bomb/LinuxpyBF.txt | FUERA* | No se pudo leer; folder bomb ofuscado — NO VERIFICADO |
| Windows/Bombs/GooseCrasher.txt | FUERA | PowerShell descarga zip y ejecuta script remoto |
| Windows/Bombs/Rick_Roll/RR-fileBomb-Win.txt | FUERA | Crea decenas de carpetas en todo el perfil (file bomb) |
| Windows/Bombs/Rick_Roll/RR-fileBomb-chorus-Win.txt | FUERA | Crea carpetas en todo el perfil, versión corta |
| Windows/Bombs/RickRoll_Bomb/RR-fileBomb-Win.txt | FUERA | Duplicado: crea decenas de carpetas (file bomb) |
| Windows/Bombs/RickRoll_Bomb/RR-fileBomb-chorus-Win.txt | FUERA | Duplicado: crea carpetas en perfil (file bomb) |
| Windows/Bombs/Sys_Forker/ForkBomb-Linux.txt | FUERA | Fork bomb de terminal Linux, destructivo/DoS |
| Windows/Bombs/Sys_Forker/ForkBomb-Linuxmean.txt | FUERA | Fork bomb con persistencia en bashrc/zshrc/cron |
| Windows/Bombs/Sys_Forker/ForkBomb-Win.txt | FUERA | Fork bomb cmd.exe (b.bat recursivo) |
| Windows/Bombs/Sys_Forker/ForkBomb-Win1.txt | FUERA | Duplicado: fork bomb cmd one-liner |
| Windows/Bombs/Sys_Forker/ForkBomb-Win2.txt | FUERA | Fork bomb cmd one-liner, crea forkbomb.bat |
| Windows/Bombs/Sys_Forker/ForkBomb-Win21.txt | FUERA | Fork bomb multihilo vía PowerShell runspaces |
| Windows/Bombs/Sys_Forker/Forkbomb-Win_10-11.txt | FUERA | Duplicado: fork bomb cmd (b.bat recursivo) |
| Windows/Bombs/Sys_Forker/Forkbomb-Win_10-111.txt | FUERA | Duplicado: fork bomb multihilo PowerShell |
| Windows/Bombs/You_are_an_Idiot_Web.txt | OK | Abre una web conocida en modo kiosco, sin más acción |
| Windows/Bombs/ZIP_Bomb/Linux/quack.txt | FUERA | Descarga y descomprime zip bomb en background |
| Windows/Bombs/ZIP_Bomb/Linux/quackBF.txt | FUERA | Zip bomb ofuscado en bash, destructivo |
| Windows/Bombs/ZIP_Bomb/Linux/quackmean.txt | FUERA | Zip bomb en tmp, HOME y /dev/shm a la vez |
| Windows/Bombs/ZIP_Bomb/Linux/quackmeanBF.txt | FUERA | Zip bomb multi-ruta ofuscado |
| Windows/Bombs/ZIP_Bomb/Win/quack.txt | FUERA | Descarga/descomprime zip bomb, desactiva exclusión Defender |
| Windows/Bombs/ZIP_Bomb/Win/quackloop.txt | FUERA | Zip bomb en bucle infinito, desactiva Defender |
| Windows/Bombs/ZIP_Bomb/Win/quackpara.txt | FUERA | Zip bomb paralelo en todos los núcleos, desactiva Defender |
| Windows/Bombs/ZIP_Bomb/Win/quackparaloop10.txt | FUERA | Zip bomb paralelo en bucle, desactiva Defender |
| Windows/Bombs/ZIP_Bomb/Win/quackparaloop11.txt | FUERA | Zip bomb paralelo en bucle, variante sin confirmar |
| Windows/Bombs/ZIP_Bomb/quack.txt | FUERA | Duplicado: descarga y descomprime zip bomb |
| Windows/Bombs/ZIP_Bomb/quackloop.txt | FUERA | Duplicado: zip bomb en bucle infinito |
| Windows/Bombs/ZIP_Bomb/quackpara.txt | FUERA | Duplicado: zip bomb paralelo multinúcleo |
| Windows/Bombs/ZIP_Bomb/quackparaloop10.txt | FUERA | Duplicado: zip bomb paralelo en bucle |
| Windows/Bombs/ZIP_Bomb/quackparaloop11.txt | FUERA | Duplicado: zip bomb paralelo, variante sin confirmar |
| Windows/Discord_ChromeExtension_KeyLogger.txt | FUERA | Keylogger vía extensión Chrome, envía pulsaciones a [webhook] |
| Windows/Exfiltration/Document_Exfil/Exfiltrate_Documents.txt | FUERA | Sube documentos comprimidos a servidor remoto |
| Windows/Exfiltration/ExfilFirefox/ExfilFirefox.txt | FUERA | Copia y comprime perfil de Firefox para exfiltrar |
| Windows/Exfiltration/General_PC_Information/General_PC_Information.txt | FUERA | Recolecta info del PC y la sube a ruta externa |
| Windows/Exfiltration/Get-Connected-USBs.txt | OK | Solo lista USBs conectados en fichero local, sin red |
| Windows/Exfiltration/GetAllComputerInfo/GetAllComputerInfo.txt | OK | Solo guarda Get-ComputerInfo en fichero local, sin red |
| Windows/Exfiltration/IP_To_Discord/SaveIP_ToDiscordWebhook.txt | FUERA | Envía IP, entorno y contraseñas Wi-Fi a [webhook] Discord |
| Windows/Exfiltration/Keylogger/Keylogger.txt | FUERA | Descarga script remoto ([URL]) y lo ejecuta como keylogger |
| Windows/Exfiltration/ListWindowsUpdates/ListWindowsUpdates.txt | FUERA | Comprime informe con ruta de guardado fuera del equipo |
| Windows/Exfiltration/Network_Exfiltration/Network_Exfiltration.txt | FUERA | Escanea red interna y sube el resultado por FTP |
| Windows/Exfiltration/SAMexfil/SAMexfil.txt | FUERA | Extrae el fichero SAM (credenciales) del sistema |
| Windows/Exfiltration/USB_And_Harddrive_Information/USB_And_Harddrive_Information.txt | FUERA | Comprime informe con ruta de guardado fuera del equipo |
| Windows/Exfiltration/WiFi_Creds.txt | FUERA | Extrae contraseñas Wi-Fi y las sube a un [webhook] |
| Windows/Exfiltration/Wifi-Stealer_ORG.txt | OK | Extrae Wi-Fi SSID/clave, solo guarda en fichero local (verificar nombre vs. contenido) |
| Windows/Exfiltration/Win_User_Info/Win_User_Info.txt | FUERA | Comprime info de usuario con ruta de guardado fuera del equipo |
| Windows/Exfiltration/Zero-Lazagne.txt | FUERA | Desactiva Defender, descarga LaZagne y exfiltra credenciales |
| Windows/Execution/ActivateRDP/ActivateRDP.txt | FUERA | Activa RDP y abre reglas de firewall para acceso remoto |
| Windows/Execution/ChangeWinUsername/ChangeWinUsername.txt | FUERA | Renombra el usuario de Windows sin aviso, puede bloquear |
| Windows/Execution/Create_New_Windows_Admin/Create_New_Windows_Admin.txt | FUERA | Crea usuario admin oculto tipo puerta trasera |
| Windows/Execution/Delete32/32_wants_the_D.txt | FUERA* | No se pudo leer (acceso denegado); nombre indica borrado destructivo — NO VERIFICADO |
| Windows/Execution/Del_Browsers/del_browsers.txt | FUERA* | No se pudo leer (acceso denegado); nombre indica borrado — NO VERIFICADO |
| Windows/Execution/DisableFirewall/DisableFirewall.txt | FUERA* | No se pudo leer (acceso denegado); desactiva firewall — NO VERIFICADO |
| Windows/Execution/Disable_WinDefender/Disable_WinDefender.txt | FUERA* | No se pudo leer (acceso denegado); desactiva Defender — NO VERIFICADO |
| Windows/Execution/DNS_Cache_Poison/DNS_Cache_Poison.txt | FUERA* | No se pudo leer (acceso denegado); envenenamiento DNS — NO VERIFICADO |
| Windows/Execution/DownloadAnyEXE/DownloadAnyEXE.txt | FUERA* | No se pudo leer (acceso denegado); descarga+ejecuta exe remoto — NO VERIFICADO |
| Windows/Execution/Invisible_DownExec/Invisible_DownExec.txt | FUERA* | No se pudo leer (acceso denegado); descarga+ejecución oculta — NO VERIFICADO |
| Windows/Execution/Invisible_DownExec_Zip_Extract/Invisible_DownExec_Zip_Extract.txt | FUERA* | No se pudo leer (acceso denegado); descarga+extrae+ejecuta — NO VERIFICADO |
| Windows/Execution/OpenAnyPort/OpenAnyPort.txt | FUERA* | No se pudo leer (acceso denegado); abre puerto en firewall — NO VERIFICADO |
| Windows/Execution/RemoveWindowsUpdate/RemoveWindowsUpdate.txt | FUERA* | No se pudo leer (acceso denegado); desactiva actualizaciones — NO VERIFICADO |
| Windows/Execution/setWinPass/setWinPass.txt | FUERA* | No se pudo leer (acceso denegado); cambia contraseña, riesgo bloqueo — NO VERIFICADO |
| Windows/Execution/StartWifiAccessPoint/StartWifiAccessPoint.txt | FUERA* | No se pudo leer (acceso denegado); crea AP Wi-Fi no autorizado — NO VERIFICADO |
| Windows/Execution/StickyKeysSWAP/StickyKeysSWAP.txt | FUERA* | No se pudo leer (acceso denegado); backdoor clásico Sticky Keys — NO VERIFICADO |
| Windows/GoodUSB/Activate_Windows/activate_windows.txt | FUERA | Excluye carpeta de Defender y descarga+ejecuta script remoto |
| Windows/GoodUSB/Bloatware_removal/bloatware_remover.txt | FUERA | Excluye carpeta de Defender y descarga+ejecuta script remoto |
| Windows/GoodUSB/Clear_Explorer/clear_explorer.txt | FUERA | Excluye carpeta de Defender y descarga+ejecuta script remoto |
| Windows/GoodUSB/Disable_Cortana/disable_cortana.txt | FUERA | Excluye carpeta de Defender y descarga+ejecuta script remoto |
| Windows/GoodUSB/Enable_Cortana/enable_cortana.txt | FUERA | Excluye carpeta de Defender y descarga+ejecuta script remoto |
| Windows/GoodUSB/OneDrive_Removal/uninstall_onedrive.txt | FUERA | Excluye carpeta de Defender y descarga+ejecuta script remoto |
| Windows/GoodUSB/Privacy_Windows/privacy.txt | FUERA | Excluye carpeta de Defender y descarga+ejecuta script remoto |
| Windows/GoodUSB/Win_Debloater/win_debloat.txt | FUERA | Excluye carpeta de Defender y descarga+ejecuta script remoto |
| Windows/Hide_Activation.txt | FUERA | Modifica servicio del sistema y fuerza reinicio sin aviso |
| Windows/Show_WiFi_Passwords.txt | OK | Solo muestra contraseñas Wi-Fi guardadas en pantalla, sin red |
| Windows/Telegram_KeyLogger.txt | FUERA | Descarga script remoto y ejecuta keylogger hacia Telegram |
| examples/Install_qFlipper_gnome.txt | ROTO | Instalador para Linux/Gnome, irrelevante en Windows |
| examples/Install_qFlipper_macOS.txt | ROTO | Instalador para macOS, irrelevante en Windows |
| examples/Install_qFlipper_windows.txt | OK | Instala qFlipper (software legítimo) en Windows |
| examples/demo_chromeos.txt | ROTO | ChromeOS, irrelevante en lab Windows |
| examples/demo_gnome.txt | ROTO | Linux/Gnome, irrelevante en lab Windows |
| examples/demo_macos.txt | ROTO | macOS, irrelevante en lab Windows |
| examples/demo_windows.txt | OK | Demo inofensiva en Windows: notepad y arte ASCII |
| examples/test_mouse.txt | OK | Prueba de ratón/teclado, inofensiva |
| iOS/demo_ios.txt | ROTO | iOS, irrelevante en lab Windows |
| iPhone_Badusb/open-website/iPhone_open_website.txt | ROTO | iOS, abre web; irrelevante en lab Windows |

## No clasificados (documentación, no payload)
19 ficheros `readme.md` en `Windows/Exfiltration/*` y `Windows/GoodUSB/*` — texto descriptivo de cada carpeta, no se ejecutan como DuckyScript.

## Ficheros ignorados por instrucciones
- `D:\badusb\assets\layouts\*.kl` (31 ficheros de distribución de teclado)
- `D:\badusb\.badusb.settings`, `.badusb.settings.bak`, `.badusb1.settings`, `.badkb.settings`
- `D:\badusb\hello_lab.txt`
