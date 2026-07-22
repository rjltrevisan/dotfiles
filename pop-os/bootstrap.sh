#!/usr/bin/env bash
# Bootstrap this dotfiles setup on a fresh machine.
# Symlinks everything into place; does NOT overwrite existing files blindly.
set -euo pipefail

DOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="$HOME"

link() {
  local src="$1" dst="$2"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "SKIP (exists, not symlink): $dst"
    return
  fi
  mkdir -p "$(dirname "$dst")"
  ln -sf "$src" "$dst"
  echo "LINK: $dst -> $src"
}

echo "==> Linking dotfiles for $USER"

# .bashrc
link "$DOT/bashrc" "$HOME_DIR/.bashrc"

# starship config
link "$DOT/.config/starship.toml" "$HOME_DIR/.config/starship.toml"

# backup script
mkdir -p "$HOME_DIR/.hermes/scripts"
link "$DOT/bin/backup-hermes.sh" "$HOME_DIR/.hermes/scripts/backup-hermes.sh"
chmod +x "$HOME_DIR/.hermes/scripts/backup-hermes.sh"

echo "==> sudoers rule (requires sudo; review before enabling)"
echo "    To enable passwordless sudo, run:"
echo "    sudo cp $DOT/sudoers.d/renato-nopasswd /etc/sudoers.d/renato-nopasswd"
echo "    sudo chmod 0440 /etc/sudoers.d/renato-nopasswd"
echo "    sudo visudo -c"

echo "==> Done. Restart your shell (or: source ~/.bashrc)"
