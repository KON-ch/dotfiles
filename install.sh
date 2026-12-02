#!/usr/bin/env bash
set -euo pipefail

dotfiles_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

for name in .shellrc .bashrc .bash_profile .zshrc; do
  source_file="$dotfiles_dir/$name"
  target="$HOME/$name"

  if [[ ! -f "$source_file" ]]; then
    echo "Missing dotfile: $source_file" >&2
    exit 1
  fi
  if [[ "$target" -ef "$source_file" ]]; then
    continue
  fi

  if [[ -e "$target" || -L "$target" ]]; then
    backup="$target.before-dotfiles"
    if [[ -d "$target" || -e "$backup" || -L "$backup" ]]; then
      echo "Cannot safely back up $target to $backup" >&2
      exit 1
    fi
    mv -- "$target" "$backup"
  fi
  ln -s -- "$source_file" "$target"
done
