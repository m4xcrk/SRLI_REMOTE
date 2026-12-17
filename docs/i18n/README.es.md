<div align="center">

<br />

<img src="../assets/logo.png" width="88" height="88" alt="SRLI_REMOTE" />

# SRLI_REMOTE

**El escritorio remoto más rápido. Host nativo de 0,5 MB (macOS · Windows · Omarchy), con latencia ultrabaja y máxima fluidez por Tailscale y LAN.**

[N.º 1 en benchmark frente a 8 apps de escritorio remoto →](https://github.com/m4xcrk/SRLI_REMOTE/blog/fastest-remote-desktop-benchmark) &nbsp;·&nbsp; [Benchmark Mac →](https://github.com/m4xcrk/SRLI_REMOTE/blog/best-remote-desktop-for-mac-benchmark)


<sub>
<a href="../../README.md">English</a> ·
<a href="README.zh-CN.md">简体中文</a> ·
<a href="README.zh-TW.md">繁體中文</a> ·
<a href="README.ja.md">日本語</a> ·
<a href="README.ko.md">한국어</a> ·
<a href="README.de.md">Deutsch</a> ·
<a href="README.fr.md">Français</a> ·
<b>Español</b> ·
<a href="README.pt.md">Português</a>
</sub>

<br /><br />

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/hero-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/hero-light.svg" />
  <img src="../assets/hero-dark.svg" width="900" alt="SRLI_REMOTE: host nativo de menos de 0,5 MB para macOS, Windows y Omarchy (Arch Linux · Hyprland) transmitiendo HEVC por hardware a 120fps por WebRTC P2P a cualquier navegador" />
</picture>

</div>

<br />

> Todos los navegadores modernos ya decodifican HEVC por hardware sobre WebRTC. Tus dispositivos ya comparten un túnel cifrado de WireGuard. Sin embargo, el software de escritorio remoto sigue pidiendo clientes Electron de 100 MB, cuentas en la nube y servidores de retransmisión de terceros.
>
> **SRLI_REMOTE es el host nativo de 0,5 MB que faltaba.** Instálalo en macOS, Windows u Omarchy (Arch Linux · Hyprland), abre un enlace o escanea un código QR en cualquier ordenador, iPad o móvil, y tendrás tu pantalla al instante - hasta 120fps, punto a punto.

<br />

## Inicio rápido

Pídele a tu agente que lo instale:

```text
Lee https://github.com/m4xcrk/SRLI_REMOTE/SKILL.md e instala SRLI_REMOTE en este equipo.
```

O, si prefieres el método tradicional:

| Plataforma | Requisitos | Descarga directa |
| :--- | :--- | :--- |
| **macOS** | macOS 13.0+ (Apple Silicon) | [SRLI_REMOTE-arm64.dmg](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-arm64.dmg) (0,52 MB) · [Réplica R2](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-arm64.dmg) |
| **Windows** | Windows 10 / 11 (x64) | [SRLI_REMOTE-windows-x64-setup.exe](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-windows-x64-setup.exe) (0,49 MB) · [Portable .zip](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-windows-x64.zip) · [Réplica R2](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-windows-x64-setup.exe) |
| **Omarchy** | Arch Linux · Hyprland (x86_64) | [Arch `.pkg.tar.zst`](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest) (262 KB) · `pacman -U srl_remote-*.pkg.tar.zst` |

1. **Instala el host** en el equipo que quieres controlar - en macOS, arrastra **SRLI_REMOTE.app** a `/Applications` y concede permisos de **Grabación de pantalla** y **Accesibilidad**; en Windows, ejecuta el instalador de archivo único (ver [windows/README.md](../../windows/README.md)); en Omarchy (Arch Linux · Hyprland), instala el paquete `.pkg.tar.zst` con `sudo pacman -U srl_remote-*.pkg.tar.zst` y activa el servicio de usuario con `systemctl --user enable --now srl_remote-host.service`.
2. **Activa HTTPS Certificates** en tu [Consola de Tailscale](https://login.tailscale.com/admin/dns) - o cambia SRLI_REMOTE al modo **LAN / VPN** para redes locales, Headscale, NetBird, ZeroTier o WireGuard propio.
3. **Conéctate** abriendo `https://<your-machine>.ts.net:7443` en cualquier navegador o escaneando el código QR en SRLI_REMOTE - sin instalar visor de SRLI_REMOTE (en modo Tailscale, el dispositivo debe estar en tu tailnet; en modo LAN / VPN, abre el enlace directamente).

> **Grants de Tailscale / firewalls restrictivos:** la interfaz web usa `tcp:7443`, mientras que el flujo WebRTC usa UDP efímero punto a punto (`udp:*`). Permite ambos desde el visor hacia el host para que ICE no se quede en `checking`.

<br />

## Comparativa

| | **SRLI_REMOTE** | TeamViewer / AnyDesk | RustDesk | Parsec | Moonlight + Sunshine |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Visor en navegador (sin instalar app)** | **Sí (cualquier navegador)** | Web (cuenta / nube) | Web (Pro / vista previa) | No | No |
| **Tamaño del paquete host** | **0,52 MB** macOS / **0,49 MB** Win / **262 KB** Omarchy | ~100-200 MB+ | ~20-40 MB | ~25-70 MB | ~40-100+ MB |
| **Sin nube de terceros ni muros de pago** | **Sí** (AGPL-3.0, Tailscale / LAN) | No (de pago / avisos) | Propio o relay | Cuenta / Warp de pago | **Sí** (LAN / VPN) |
| **HEVC por hardware hasta 120fps** | **Sí** | No (FPS limitados) | Parcial | **Sí** | **Sí** |
| **Pantalla virtual + ajuste de pantalla** | **Sí** (nativo / VDD en 1 clic) | Limitado / de pago | Manual | De pago (Warp) | Manual |
| **Desbloqueo remoto (bloqueo / UAC)** | **Sí** (servicio nativo) | **Sí** | **Sí** | Limitado | **Sí** |
| **CLI para agentes + `SKILL.md`** | **Sí** | No | No | No | No |
| **Soporte puntual para usuarios no técnicos** | No (requiere Tailscale o LAN/VPN) | **Sí** | **Sí** | Requiere cuenta | No (LAN / VPN) |
| **Host Linux** | **Sí** (Omarchy · Arch / Hyprland) | **Sí** | **Sí** | Solo cliente | **Sí** |
| **HDR / 4:4:4 / mando de juego** | No (enfoque escritorio 4:2:0 SDR) | No | No | **Sí** (4:4:4 de pago) | **Sí** |

<br />

## Bajo el capó

<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/arch-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/arch-light.svg" />
  <img src="../assets/arch-dark.svg" width="900" alt="Arquitectura P2P sin servidores intermedios de SRLI_REMOTE: cualquier navegador se conecta directamente al host macOS, Windows u Omarchy por WebRTC DTLS/SRTP sobre Tailscale WireGuard o LAN" />
</picture>
<br /><br />
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/stack-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/stack-light.svg" />
  <img src="../assets/stack-dark.svg" width="900" alt="Arquitectura nativa sin frameworks de SRLI_REMOTE: captura con ScreenCaptureKit, DXGI y Hyprland; HEVC por hardware con VideoToolbox, NVENC/AMF/QSV y VA-API; y TailRTC propio sin Electron ni Qt" />
</picture>
</div>

<br />

- **Motor WebRTC propio en C puro (`TailRTC`)** - Sustituye el pesado `libwebrtc` de Google por una pila C11 compacta ([`tailrtc/`](../../tailrtc/README.md)) con vídeo HEVC/H.264 por hardware (`VideoToolbox`, NVENC, AMF, QuickSync, VA-API), audio Opus (`AudioToolbox` de Apple en macOS, `TailOpus` integrado en Windows y Linux), control de congestión y canales de datos. Reduce el `.dmg` firmado de macOS a **`0,52 MB`**.
- **Hosts nativos sin frameworks** - Escritos directamente sobre APIs del sistema: AppKit puro y `Network.framework` en macOS, Win32/Direct2D puro y Winsock2 en Windows (`0,49 MB`), y en Omarchy (`Arch Linux · Hyprland`, paquete `.pkg.tar.zst` de `262 KB`) interfaz Hub nativa en Wayland en C11 puro, audio PipeWire, entrada y portapapeles Wayland, activación automática de pantalla con bloqueo de suspensión y Wake-on-LAN. Sin WebView, FFmpeg ni DLLs externas.
- **Diseñado para escritorio y táctil** - Abre ventanas independientes sin bordes en macOS y Windows, o la interfaz Hub nativa de Wayland en Omarchy; en móviles y tablets ofrece cursor local fluido, controles táctiles flotantes con arrastre con una mano, modificadores según SO (`⌘ ⌃ ⌥ ⇧` / `Ctrl Win Alt`), modos de transmisión **`Maxxing`** / **`Ahorro de datos`** y transferencia de archivos en 3 zonas (**Descargas**, **Escritorio**, **Portapapeles**).
- **Pantallas virtuales y desbloqueo remoto** - Pantallas virtuales Retina HiDPI nativas en Mac headless, controlador VDD open source en 1 clic con verificación SHA-256 en Windows, pantallas virtuales headless en Hyprland (`--headless`) en Omarchy y un diminuto servicio local `SMAppService` LaunchDaemon / Windows Service para pantalla de bloqueo y UAC.

<br />

## CLI y agentes de IA

macOS, Windows y Omarchy incluyen una CLI `srl_remote` con salida en texto plano para personas y agentes de IA (ver [SKILL.md](../../SKILL.md)):

```sh
srl_remote start                                           # Inicia el host en segundo plano y muestra la URL (Omarchy: srl_remote up)
srl_remote status                                          # URL, pantallas, permisos, sesiones y nodos en línea
srl_remote wake <peer|mac>                                 # Despierta un equipo en suspensión por LAN o relay Tailnet (macOS / Windows)
srl_remote display add --width 1920 --height 1080 --hidpi  # Crea una pantalla virtual 2x HiDPI (macOS)
srl_remote stop                                            # Detiene el host (Omarchy: systemctl --user stop srl_remote-host.service)
```

<details>
<summary><b>Compilar desde el código fuente y desarrollo</b></summary>

<br />

```sh
# macOS (Swift 5.10+ / Xcode Command Line Tools)
./macos/install.sh
open ~/Applications/SRLI_REMOTE.app

# Windows (CMake 3.24+ / Visual Studio 2022 Build Tools)
.\windows\build.ps1 -Architecture x64

# Omarchy / Arch Linux (CMake + Ninja + Wayland + PipeWire)
./tailrtc/scripts/build_mbedtls_min.sh
cmake -S linux -B linux/build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build linux/build
```

Consulta **[docs/DEVELOPMENT.md](../DEVELOPMENT.md)** para notarización de Apple (`macos/release.sh`), benchmarks y pruebas E2E.

</details>

<br />

## Filosofía

Lo próximo: soporte más amplio para escritorios Linux más allá de Omarchy / Hyprland.

SRLI_REMOTE es un proyecto **open-source con criterio propio** (no abierto a contribuciones externas) mantenido bajo un enfoque clean-room, por lo que no se necesitan ni se aceptan Pull Requests externos ni parches o propuestas de implementación de código (los PR externos se cierran automáticamente). Lo que realmente ayuda es abrir un [Issue](https://github.com/m4xcrk/SRLI_REMOTE/issues) con informes de errores claros y pasos para reproducirlos, casos de prueba, diagnósticos reales (incluido `srl_remote status`) o sugerencias de funciones y diseño.

<br />

## Apoyar

Si SRLI_REMOTE reemplazó una suscripción de escritorio remoto de pago o te ahorró problemas, puedes apoyar su desarrollo:


---

<div align="center">

<sub>
Licenciado bajo <a href="../../LICENSE">AGPL-3.0</a> · <a href="../../SECURITY.md">Seguridad</a> · <a href="../../THIRD_PARTY_LICENSES.md">Licencias de terceros</a><br />
</sub>

</div>
