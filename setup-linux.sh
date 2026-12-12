#!/usr/bin/env bash

set -euo pipefail

if [[ $(uname -s) != Linux ]] || ! command -v apt-get >/dev/null 2>&1; then
  echo 'This setup requires Linux with apt-get (Debian or Ubuntu).' >&2
  exit 1
fi

apt_command=(apt-get)
if (( EUID != 0 )); then
  if ! command -v sudo >/dev/null 2>&1; then
    echo 'Installing system packages requires root or sudo.' >&2
    exit 1
  fi
  apt_command=(sudo apt-get)
fi

"${apt_command[@]}" update
"${apt_command[@]}" install -y --no-install-recommends zsh git curl ca-certificates

codex_bin_dir="$HOME/.local/bin"
export PATH="$codex_bin_dir:$PATH"
if ! command -v codex >/dev/null 2>&1; then
  installer=$(mktemp)
  trap 'rm -f -- "$installer"' EXIT
  curl -fsSL https://chatgpt.com/codex/install.sh -o "$installer"
  CODEX_INSTALL_DIR="$codex_bin_dir" CODEX_NON_INTERACTIVE=1 sh "$installer"
fi

zsh --version
git --version
codex --version
