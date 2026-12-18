<div align="center">

<br />

<img src="docs/assets/logo.png" width="88" height="88" alt="SRLI_REMOTE" />

# SRLI_REMOTE

**The fastest remote desktop. 0.5 MB native host (macOS · Windows · Omarchy), ultra-low-latency, butter smooth, over Tailscale & LAN.**

<br /><br />

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/hero-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/hero-light.svg" />
  <img src="docs/assets/hero-dark.svg" width="900" alt="SRLI_REMOTE: under-0.5 MB native macOS, Windows, and Omarchy (Arch Linux · Hyprland) remote desktop host streaming 120fps hardware HEVC via P2P WebRTC to any browser over Tailscale or LAN" />
</picture>

</div>

<br />

> Every modern browser already decodes hardware HEVC over WebRTC. Your devices already share an encrypted WireGuard tunnel. Yet remote desktop software still demands 100 MB Electron clients, cloud accounts, and third-party relays.
>
> **SRLI_REMOTE is the missing 0.5 MB native host.** Install it on macOS, Windows, or Omarchy (Arch Linux · Hyprland), open a link or scan a QR code on any desktop, iPad, or phone, and your screen is right there - at up to 120fps, peer-to-peer.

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

<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/arch-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/arch-light.svg" />
  <img src="docs/assets/arch-dark.svg" width="900" alt="SRLI_REMOTE zero-relay P2P architecture: any browser connects directly to the macOS, Windows, or Omarchy host via WebRTC DTLS/SRTP over Tailscale WireGuard or LAN with no cloud server" />
</picture>
<br /><br />
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/stack-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/stack-light.svg" />
  <img src="docs/assets/stack-dark.svg" width="900" alt="SRLI_REMOTE zero-framework native stack: ScreenCaptureKit, DXGI, and Hyprland capture; VideoToolbox, NVENC/AMF/QSV, and VA-API HEVC encoding; and custom TailRTC without Electron or Qt" />
</picture>
<br /><br />
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://github.com/m4xcrk/SRLI_REMOTE/api/size-history.svg?theme=dark" />
  <source media="(prefers-color-scheme: light)" srcset="https://github.com/m4xcrk/SRLI_REMOTE/api/size-history.svg?theme=light" />
  <img src="https://github.com/m4xcrk/SRLI_REMOTE/api/size-history.svg?theme=dark" width="900" alt="SRLI_REMOTE release binary size history chart: signed macOS .dmg, Windows setup.exe, and Omarchy .pkg.tar.zst packages tracked against the 500 KB ceiling across releases" />
</picture>
</div>

<br />

- **Custom pure-C WebRTC engine (`TailRTC`)** - Replaces Google's multi-megabyte `libwebrtc` with a small C11 stack ([`tailrtc/`](tailrtc/README.md)) supporting hardware HEVC/H.264 video (`VideoToolbox`, NVENC, AMF, QuickSync, VA-API), Opus audio (Apple `AudioToolbox` on macOS, in-tree `TailOpus` on Windows & Linux), congestion control, and data channels. Brings the signed macOS `.dmg` down to **`0.52 MB`**.
- **Zero-framework native hosts** - Written directly against OS APIs: pure AppKit and `Network.framework` on macOS, pure Win32/Direct2D and Winsock2 on Windows (`0.49 MB` installer), and pure C11 Wayland Hub UI, PipeWire audio, Wayland input/clipboard, automatic display wake & sleep inhibit, and Wake-on-LAN on Omarchy (`Arch Linux · Hyprland`, `262 KB` `.pkg.tar.zst` package). No WebView, no FFmpeg, and no bundled runtime DLLs.
- **Built for desktop and touch** - Opens as a frameless desktop app window on macOS and Windows, or a native Wayland Hub UI on Omarchy; on phones and tablets, adds a smooth local cursor, floating touch controls with one-handed hold-and-slide drag, OS-aware modifier keys (`⌘ ⌃ ⌥ ⇧` / `Ctrl Win Alt`), **`Maxxing`** / **`Data Saver`** stream modes, and drag-and-drop file transfer (**Downloads**, **Desktop**, **Clipboard**).
- **Virtual displays & remote unlock** - Creates native HiDPI virtual displays on headless Macs, offers a 1-click signed virtual display driver on Windows, supports Hyprland headless virtual displays (`--headless`) on Omarchy, and includes an optional local background helper so you can unlock the Lock Screen and answer UAC prompts remotely.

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

## Philosophy

Broader Linux desktop support beyond Omarchy / Hyprland is next.

SRLI_REMOTE is an **opinionated, open-source** (not open-contribution) project maintained clean-room, so external pull requests and suggested code patches or implementations are not needed or accepted (PRs are closed automatically). What genuinely helps is opening an [Issue](https://github.com/m4xcrk/SRLI_REMOTE/issues) with clear bug reports and reproduction steps, test cases, real-world diagnostics (including `srl_remote status`), or feature and design directions.

<br />

## Star History

<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://github.com/m4xcrk/SRLI_REMOTE/api/stars.svg?theme=dark" />
  <source media="(prefers-color-scheme: light)" srcset="https://github.com/m4xcrk/SRLI_REMOTE/api/stars.svg?theme=light" />
  <img src="https://github.com/m4xcrk/SRLI_REMOTE/api/stars.svg?theme=dark" width="900" alt="SRLI_REMOTE GitHub Star History chart" />
</picture>
</div>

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
