#!/usr/bin/env bash
set -euo pipefail

cd -P -- "$(dirname -- "$0")"

for name in .shellrc .bashrc .bash_profile .zshrc; do
  source_file="$PWD/$name"
  target="$HOME/$name"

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
