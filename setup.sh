#!/usr/bin/env bash

set -euo pipefail

if [[ $(uname -s) != Darwin ]]; then
  echo 'This setup is for macOS.' >&2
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
brew install mise
brew install --cask codex

for config_file in .zshrc .bash_profile .bashrc .shellrc; do
  source_file="$script_dir/$config_file"
  target_file="$HOME/$config_file"

  if [[ -L "$target_file" ]]; then
    continue
  fi

  # An existing Bash login profile controls whether it loads ~/.bashrc.
  if [[ "$config_file" == .bash_profile && -e "$target_file" ]]; then
    continue
  fi

  if [[ -e "$target_file" && ! -f "$target_file" ]]; then
    echo "Cannot add a source line to $target_file" >&2
    exit 1
  fi

  printf -v source_line 'source %q' "$source_file"
  if [[ -f "$target_file" ]]; then
    if grep -Fxq -- "$source_line" "$target_file"; then
      continue
    fi
    printf '\n%s\n' "$source_line" >> "$target_file"
  else
    printf '%s\n' "$source_line" > "$target_file"
  fi
  echo "Added $source_file to $target_file"
done

echo "Open a new terminal, or run: source ~/.zshrc"
