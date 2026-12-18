<div align="center">

<br />

<img src="docs/assets/logo.png" width="88" height="88" alt="SRLI_REMOTE" />

# SRLI_REMOTE

**The fastest remote desktop. 0.5 MB native host (macOS · Windows · Omarchy), ultra-low-latency, butter smooth, over Tailscale & LAN.**

<br />

<sub>
<b>English</b> ·
<a href="docs/i18n/README.zh-CN.md">简体中文</a> ·
<a href="docs/i18n/README.zh-TW.md">繁體中文</a> ·
<a href="docs/i18n/README.ja.md">日本語</a> ·
<a href="docs/i18n/README.ko.md">한국어</a> ·
<a href="docs/i18n/README.de.md">Deutsch</a> ·
<a href="docs/i18n/README.fr.md">Français</a> ·
<a href="docs/i18n/README.es.md">Español</a> ·
<a href="docs/i18n/README.pt.md">Português</a>
</sub>

<br />

## Quick Start

Ask your agent to install it:

```text
Read https://github.com/m4xcrk/SRLI_REMOTE/SKILL.md and install SRLI_REMOTE on this machine.
```

Or, if you prefer the traditional way:

| Platform | Requirements | Direct Download |
| :--- | :--- | :--- |
| **macOS** | macOS 13.0+ (Apple Silicon) | [SRLI_REMOTE-arm64.dmg](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-arm64.dmg) (0.52 MB) · [Mirror](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-arm64.dmg) |
| **Windows** | Windows 10 / 11 (x64) | [SRLI_REMOTE-windows-x64-setup.exe](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-windows-x64-setup.exe) (0.49 MB) · [Portable .zip](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-windows-x64.zip) · [Mirror](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-windows-x64-setup.exe) |
| **Omarchy** | Arch Linux · Hyprland (x86_64) | [Arch `.pkg.tar.zst`](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest) (262 KB) · `pacman -U srl_remote-*.pkg.tar.zst` |

1. **Install the host** on the machine you want to control - on macOS, drag **SRLI_REMOTE.app** to `/Applications` and grant **Screen Recording** & **Accessibility**; on Windows, run the single-file installer (see [windows/README.md](windows/README.md)); on Omarchy (Arch Linux · Hyprland), install the `.pkg.tar.zst` package with `sudo pacman -U srl_remote-*.pkg.tar.zst` and enable the user service with `systemctl --user enable --now srl_remote-host.service`.
2. **Enable HTTPS Certificates** in your [Tailscale Admin Console](https://login.tailscale.com/admin/dns) - or switch SRLI_REMOTE to **LAN / VPN** mode for local networks, Headscale, NetBird, ZeroTier, or custom WireGuard.
3. **Connect** by opening `https://<your-machine>.ts.net:7443` in any browser or scanning the QR code in SRLI_REMOTE - no SRLI_REMOTE viewer app needed (in Tailscale mode, your viewing device needs tailnet access; in LAN / VPN mode, open directly).

> **Restrictive Tailscale grants / firewalls:** the web UI uses `tcp:7443`, while WebRTC media uses ephemeral peer-to-peer UDP (`udp:*`). Allow both from viewer to host so ICE does not stall at `checking`.

<br />

## Under the Hood

### Architecture

<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/arch-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/arch-light.svg" />
  <img src="docs/assets/arch-dark.svg" width="700" alt="SRLI_REMOTE zero-relay P2P architecture: any browser connects directly to the macOS, Windows, or Omarchy host via WebRTC DTLS/SRTP over Tailscale WireGuard or LAN with no cloud server" />
</picture>
</div>

<br />

SRLI_REMOTE is a custom pure-C WebRTC engine (`TailRTC`) that replaces Google's multi-megabyte `libwebrtc` with a small C11 stack supporting hardware HEVC/H.264 video (`VideoToolbox`, NVENC, AMF, QuickSync, VA-API), Opus audio (Apple `AudioToolbox` on macOS, in-tree `TailOpus` on Windows & Linux), congestion control, and data channels. Brings the signed macOS `.dmg` down to **`0.52 MB`**.

### Stack

<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/stack-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/stack-light.svg" />
  <img src="docs/assets/stack-dark.svg" width="700" alt="SRLI_REMOTE zero-framework native stack: ScreenCaptureKit, DXGI, and Hyprland capture; VideoToolbox, NVENC/AMF/QSV, and VA-API HEVC encoding; and custom TailRTC without Electron or Qt" />
</picture>
</div>

<br />

Zero-framework native hosts written directly against OS APIs: pure AppKit and `Network.framework` on macOS, pure Win32/Direct2D and Winsock2 on Windows (`0.49 MB` installer), and pure C11 Wayland Hub UI, PipeWire audio, Wayland input/clipboard, automatic display wake & sleep inhibit, and Wake-on-LAN on Omarchy (`Arch Linux · Hyprland`, `262 KB` `.pkg.tar.zst` package). No WebView, no FFmpeg, and no bundled runtime DLLs.

<br />

## CLI & AI Agents

macOS, Windows, and Omarchy ship a clean `srl_remote` CLI with plain-text output for humans and AI agents (see [SKILL.md](SKILL.md)):

```sh
srl_remote start                                           # Start host silently & print URL (Omarchy: srl_remote up)
srl_remote status                                          # URL, displays, permissions, active sessions & peers
srl_remote wake <peer|mac>                                 # Wake a sleeping peer over LAN or Tailnet relay (macOS / Windows)
srl_remote display add --width 1920 --height 1080 --hidpi  # Create a 2x HiDPI virtual display (macOS)
srl_remote stop                                            # Stop host (Omarchy: systemctl --user stop srl_remote-host.service)
```

<br />

<details>
<summary><b>Build from source &amp; development</b></summary>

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

See **[docs/DEVELOPMENT.md](docs/DEVELOPMENT.md)** for Apple notarization (`macos/release.sh`), benchmark harness, and E2E test instructions.

</details>

<br />

## Support

If SRLI_REMOTE replaced a paid remote desktop subscription or saved you a headache, consider supporting ongoing development:

---

<div align="center">

<sub>
Licensed under <a href="LICENSE">AGPL-3.0</a> · <a href="SECURITY.md">Security</a> · <a href="THIRD_PARTY_LICENSES.md">Third-Party Licenses</a><br />
Built by <a href="https://m4xcrk.github.io/">m4xcrk</a>
</sub>

</div>
