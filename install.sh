#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

link() {
  local src="$1"
  local dst="$2"

  # dst の親ディレクトリは作る
  mkdir -p "$(dirname "$dst")"

  # すでに存在するなら退避（symlinkでも退避して張り直す）
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    local ts
    ts="$(date +"%Y%m%d-%H%M%S")"
    mv "$dst" "${dst}.bak-${ts}"
    echo "Backed up: $dst -> ${dst}.bak-${ts}"
  fi

  ln -s "$src" "$dst"
  echo "Linked: $dst -> $src"
}

# Starship
link "$DOTFILES_DIR/.config/starship/starship.toml" "$HOME/.config/starship/starship.toml"
