<div align="center">

<br />

<img src="../assets/logo.png" width="88" height="88" alt="SRLI_REMOTE" />

# SRLI_REMOTE

**Le bureau à distance le plus rapide. Hôte natif de 0,5 Mo (macOS · Windows · Omarchy), très faible latence et fluidité exemplaire, via Tailscale et LAN.**

[N°1 au benchmark face à 8 apps de bureau à distance →](https://github.com/m4xcrk/SRLI_REMOTE/blog/fastest-remote-desktop-benchmark) &nbsp;·&nbsp; [Benchmark Mac →](https://github.com/m4xcrk/SRLI_REMOTE/blog/best-remote-desktop-for-mac-benchmark)


<sub>
<a href="../../README.md">English</a> ·
<a href="README.zh-CN.md">简体中文</a> ·
<a href="README.zh-TW.md">繁體中文</a> ·
<a href="README.ja.md">日本語</a> ·
<a href="README.ko.md">한국어</a> ·
<a href="README.de.md">Deutsch</a> ·
<b>Français</b> ·
<a href="README.es.md">Español</a> ·
<a href="README.pt.md">Português</a>
</sub>

<br /><br />

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/hero-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/hero-light.svg" />
  <img src="../assets/hero-dark.svg" width="900" alt="SRLI_REMOTE : hôte natif de moins de 0,5 Mo pour macOS, Windows et Omarchy (Arch Linux · Hyprland) diffusant en HEVC matériel à 120 fps via WebRTC P2P vers tout navigateur" />
</picture>

</div>

<br />

> Chaque navigateur moderne décode déjà le HEVC matériel via WebRTC. Vos appareils partagent déjà un tunnel WireGuard chiffré. Pourtant, les logiciels de bureau à distance exigent encore des clients Electron de 100 Mo, des comptes cloud et des relais tiers.
>
> **SRLI_REMOTE est l'hôte natif de 0,5 Mo qui manquait.** Installez-le sur macOS, Windows ou Omarchy (Arch Linux · Hyprland), ouvrez un lien ou scannez un QR code depuis un ordinateur, un iPad ou un téléphone, et votre écran s'affiche instantanément - jusqu'à 120 fps, en pair-à-pair.

<br />

## Démarrage rapide

Demandez à votre agent de l'installer :

```text
Lis https://github.com/m4xcrk/SRLI_REMOTE/SKILL.md et installe SRLI_REMOTE sur cette machine.
```

Ou, si vous préférez la méthode traditionnelle :

| Plateforme | Prérequis | Téléchargement direct |
| :--- | :--- | :--- |
| **macOS** | macOS 13.0+ (Apple Silicon) | [SRLI_REMOTE-arm64.dmg](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-arm64.dmg) (0,52 Mo) · [Miroir R2](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-arm64.dmg) |
| **Windows** | Windows 10 / 11 (x64) | [SRLI_REMOTE-windows-x64-setup.exe](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-windows-x64-setup.exe) (0,49 Mo) · [Portable .zip](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-windows-x64.zip) · [Miroir R2](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest/download/SRLI_REMOTE-windows-x64-setup.exe) |
| **Omarchy** | Arch Linux · Hyprland (x86_64) | [Arch `.pkg.tar.zst`](https://github.com/m4xcrk/SRLI_REMOTE/releases/latest) (262 Ko) · `pacman -U srl_remote-*.pkg.tar.zst` |

1. **Installez l'hôte** sur la machine à contrôler - sur macOS, glissez **SRLI_REMOTE.app** dans `/Applications` et accordez **Enregistrement de l'écran** et **Accessibilité** ; sur Windows, lancez le programme d'installation autonome (voir [windows/README.md](../../windows/README.md)) ; sur Omarchy (Arch Linux · Hyprland), installez le paquet `.pkg.tar.zst` avec `sudo pacman -U srl_remote-*.pkg.tar.zst` et activez le service utilisateur avec `systemctl --user enable --now srl_remote-host.service`.
2. **Activez les certificats HTTPS** (*HTTPS Certificates*) dans votre [console Tailscale](https://login.tailscale.com/admin/dns) - ou basculez SRLI_REMOTE en mode **LAN / VPN** pour les réseaux locaux, Headscale, NetBird, ZeroTier ou une configuration WireGuard personnalisée.
3. **Connectez-vous** en ouvrant `https://<your-machine>.ts.net:7443` dans n'importe quel navigateur ou en scannant le QR code affiché par SRLI_REMOTE - sans installer de client SRLI_REMOTE (en mode Tailscale, l'appareil doit être connecté au tailnet ; en mode LAN / VPN, ouvrez directement).

> **Règles Tailscale / pare-feu restrictifs :** l'interface web utilise `tcp:7443`, tandis que le flux WebRTC utilise l'UDP éphémère pair-à-pair (`udp:*`). Autorisez les deux du client vers l'hôte pour éviter qu'ICE ne reste bloqué sur `checking`.

<br />

## Comparatif

| | **SRLI_REMOTE** | TeamViewer / AnyDesk | RustDesk | Parsec | Moonlight + Sunshine |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Client web (sans application)** | **Oui (tout navigateur)** | Web (compte / cloud) | Web (Pro / aperçu) | Non | Non |
| **Taille du logiciel hôte** | **0,52 Mo** macOS / **0,49 Mo** Win / **262 Ko** Omarchy | ~100-200 Mo+ | ~20-40 Mo | ~25-70 Mo | ~40-100+ Mo |
| **Sans relais tiers ni paywall** | **Oui** (AGPL-3.0, Tailscale / LAN) | Non (payant / popups) | Auto-hébergé ou relais | Compte / Warp payant | **Oui** (LAN / VPN) |
| **HEVC matériel jusqu'à 120 fps** | **Oui** | Non (fréquence bureautique) | Partiel | **Oui** | **Oui** |
| **Écran virtuel + adaptation à l'écran** | **Oui** (natif / VDD 1 clic) | Limité / payant | Manuel | Payant (Warp) | Manuel |
| **Déverrouillage à distance (écran verrouillé / UAC)** | **Oui** (service natif) | **Oui** | **Oui** | Limité | **Oui** |
| **CLI pour agents IA + `SKILL.md`** | **Oui** | Non | Non | Non | Non |
| **Assistance ponctuelle grand public** | Non (Tailscale ou LAN/VPN requis) | **Oui** | **Oui** | Compte requis | Non (LAN / VPN) |
| **Hôte Linux** | **Oui** (Omarchy · Arch / Hyprland) | **Oui** | **Oui** | Client uniquement | **Oui** |
| **HDR / 4:4:4 / manettes de jeu** | Non (bureau SDR 4:2:0) | Non | Non | **Oui** (4:4:4 payant) | **Oui** |

<br />

## Sous le capot

<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/arch-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/arch-light.svg" />
  <img src="../assets/arch-dark.svg" width="900" alt="Architecture P2P sans relais de SRLI_REMOTE : tout navigateur se connecte directement à l'hôte macOS, Windows ou Omarchy en WebRTC DTLS/SRTP via Tailscale WireGuard ou LAN sans serveur cloud" />
</picture>
<br /><br />
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/stack-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/stack-light.svg" />
  <img src="../assets/stack-dark.svg" width="900" alt="Pile logicielle native sans framework de SRLI_REMOTE : capture ScreenCaptureKit, DXGI et Hyprland ; encodage matériel HEVC VideoToolbox, NVENC/AMF/QSV et VA-API ; et TailRTC maison sans Electron ni Qt" />
</picture>
</div>

<br />

- **Moteur WebRTC maison en C pur (`TailRTC`)** - Remplace le lourd `libwebrtc` de Google par une pile C11 compacte ([`tailrtc/`](../../tailrtc/README.md)) gérant l'encodage matériel HEVC/H.264 (`VideoToolbox`, NVENC, AMF, QuickSync, VA-API), l'audio Opus (`AudioToolbox` Apple sur macOS, `TailOpus` intégré sur Windows et Linux), le contrôle de congestion et les canaux de données. Réduit le `.dmg` macOS signé à **`0,52 Mo`**.
- **Hôtes natifs sans framework** - Écrits directement sur les API système : AppKit pur et `Network.framework` sur macOS, Win32/Direct2D pur et Winsock2 sur Windows (programme d'installation de `0,49 Mo`), et sur Omarchy (`Arch Linux · Hyprland`, paquet `.pkg.tar.zst` de `262 Ko`) interface Hub native Wayland en C11 pur, audio PipeWire, clavier/souris et presse-papiers Wayland, réveil d'écran automatique avec blocage de mise en veille et Wake-on-LAN. Sans WebView, FFmpeg ni DLL tierce.
- **Pensé pour le bureau et le tactile** - Ouvre une fenêtre d'application sans bordure sur macOS et Windows, ou l'interface Hub native Wayland sur Omarchy ; sur mobile et tablette, ajoute un curseur local fluide, des contrôles tactiles flottants avec glisser-déposer à une main, des touches modificatrices adaptées à l'OS (`⌘ ⌃ ⌥ ⇧` / `Ctrl Win Alt`), les modes de flux **`Maxxing`** / **`Éco. données`** et le transfert de fichiers en 3 zones (**Téléchargements**, **Bureau**, **Presse-papiers**).
- **Écrans virtuels et déverrouillage à distance** - Écrans virtuels Retina HiDPI natifs sur Mac sans écran, pilote VDD open source en 1 clic avec vérification SHA-256 sur Windows, écrans virtuels sans écran Hyprland (`--headless`) sur Omarchy, et léger service local `SMAppService` LaunchDaemon / Windows Service pour l'écran de verrouillage et l'UAC.

<br />

## CLI et agents IA

macOS, Windows et Omarchy embarquent une CLI `srl_remote` à sortie texte brute pour humains et agents IA (voir [SKILL.md](../../SKILL.md)) :

```sh
srl_remote start                                           # Démarrer l'hôte en silence et afficher l'URL (Omarchy : srl_remote up)
srl_remote status                                          # URL, écrans, permissions, sessions et pairs en ligne
srl_remote wake <peer|mac>                                 # Réveiller un pair en veille via LAN ou relais Tailnet (macOS / Windows)
srl_remote display add --width 1920 --height 1080 --hidpi  # Créer un écran virtuel 2x HiDPI (macOS)
srl_remote stop                                            # Arrêter l'hôte (Omarchy : systemctl --user stop srl_remote-host.service)
```

<details>
<summary><b>Compiler depuis les sources et développement</b></summary>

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

Consultez **[docs/DEVELOPMENT.md](../DEVELOPMENT.md)** pour la notarisation Apple (`macos/release.sh`), les benchmarks et les tests E2E.

</details>

<br />

## Philosophie

La suite : un support plus large des environnements de bureau Linux au-delà d'Omarchy / Hyprland.

SRLI_REMOTE est un projet **open source aux choix affirmés** (non ouvert aux contributions externes) maintenu en interne (clean-room) : les Pull Requests externes ainsi que les correctifs ou propositions d'implémentation de code ne sont ni nécessaires ni acceptés (les PR externes sont fermées automatiquement). Ce qui aide vraiment, c'est d'ouvrir une [Issue](https://github.com/m4xcrk/SRLI_REMOTE/issues) avec des rapports de bugs clairs et leurs étapes de reproduction, des cas de test, des diagnostics réels (y compris `srl_remote status`) ou des orientations fonctionnelles et de conception.

<br />

## Soutenir

Si SRLI_REMOTE a remplacé un abonnement payant ou vous a fait gagner du temps, vous pouvez soutenir le développement :


---

<div align="center">

<sub>
Sous licence <a href="../../LICENSE">AGPL-3.0</a> · <a href="../../SECURITY.md">Sécurité</a> · <a href="../../THIRD_PARTY_LICENSES.md">Licences tierces</a><br />
</sub>

</div>
