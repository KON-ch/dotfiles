#!/usr/bin/env bash

set -euo pipefail

if [[ $(uname -s) != Darwin ]]; then
  echo 'This setup is for macOS. On Debian or Ubuntu, run bash setup-linux.sh.' >&2
  exit 1
fi

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

load_homebrew() {
  local executable
  if command -v brew >/dev/null 2>&1; then
    return 0
  fi

  for executable in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$executable" ]; then
      eval "$("$executable" shellenv bash)"
      command -v brew >/dev/null 2>&1
      return
    fi
  done
  return 1
}

if ! load_homebrew; then
  installer=$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)
  /bin/bash -c "$installer"
  if ! load_homebrew; then
    echo "Homebrew could not be found after installation." >&2
    exit 1
  fi
fi

brew install git
brew install --cask codex

for config_file in .zshrc .bash_profile .bashrc .shellrc; do
  source_file="$script_dir/$config_file"
  target_file="$HOME/$config_file"

  if [ ! -e "$target_file" ] && [ ! -L "$target_file" ]; then
    ln -s "$source_file" "$target_file"
    echo "Created $target_file -> $source_file"
  fi
done

echo "Open a new terminal, or run: source ~/.zshrc"
