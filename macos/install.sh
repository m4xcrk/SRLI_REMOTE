#!/bin/bash
set -eu
cd "$(dirname "$0")"
./build.sh
app="$HOME/Applications/SRLI_REMOTE.app"
mkdir -p "$HOME/Applications"
if [[ -e "$app" ]] && [[ "$(defaults read "$app/Contents/Info" CFBundleIdentifier)" != com.reddawn.srl_remote ]]; then
    echo "Another app occupies $app." >&2
    exit 1
fi
rsync -a --delete .build/SRLI_REMOTE.app/ "$app/"
codesign --verify --deep --strict "$app"

cli_target="$app/Contents/MacOS/SRLI_REMOTE"
if [[ -d /opt/homebrew/bin && -w /opt/homebrew/bin ]]; then
    ln -sf "$cli_target" /opt/homebrew/bin/srl_remote
    printf 'Installed %s (CLI: /opt/homebrew/bin/srl_remote)\n' "$app"
else
    mkdir -p "$HOME/.local/bin"
    ln -sf "$cli_target" "$HOME/.local/bin/srl_remote"
    printf 'Installed %s (CLI: %s/.local/bin/srl_remote)\n' "$app" "$HOME"
fi
