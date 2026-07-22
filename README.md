# dotfiles

Portable configuration for renato's Pop!_OS dev workstation, managed by Hermes.

## What's included
- `bashrc` — shell config: zoxide (`z`), eza aliases, `bat`, starship prompt, gh/uv completions
- `.config/starship.toml` — tuned starship prompt with exit-code feedback
- `bin/backup-hermes.sh` — weekly Hermes-config backup (writes failure flag on error)
- `sudoers.d/renato-nopasswd` — passwordless sudo drop-in (review before enabling!)
- `packages.txt` — list of apt packages to install
- `bootstrap.sh` — symlinks everything into place on a fresh machine

## Install on a new machine
```bash
git clone git@github.com:rjltrevisan/dotfiles.git
cd dotfiles
./bootstrap.sh
# then: sudo apt install -y $(cat packages.txt)   # minus fd-find note below
# install gh, uv, lazygit, starship, FiraCode Nerd Font per packages.txt comments
```

## Notes
- `fd-find` installs the binary as `fdfind`; symlink it: `ln -s $(which fdfind) ~/.local/bin/fd`
- Select "FiraCode Nerd Font" in your terminal for the prompt icons to render.
- The sudoers file grants passwordless sudo — only enable on machines you trust.
