# Pop!_OS dotfiles (machine: this workstation)

Per-machine config managed by Hermes. Sits alongside other machines' configs
in the same `dotfiles` repo (e.g. `hypr/`, `waybar/` from the "sparky" machine).

## What's here
- `bashrc` — shell: zoxide (`z`), eza aliases, `bat`, starship prompt, gh/uv completions
- `.config/starship.toml` — tuned starship prompt with exit-code feedback
- `bin/backup-hermes.sh` — weekly Hermes-config backup (writes failure flag on error)
- `sudoers.d/renato-nopasswd` — passwordless sudo drop-in (review before enabling!)
- `packages.txt` — apt packages to install
- `bootstrap.sh` — symlinks everything into place on a fresh Pop!_OS machine

## Install on a fresh machine
```bash
git clone git@github.com:rjltrevisan/dotfiles.git
cd dotfiles/pop-os
./bootstrap.sh
sudo apt install -y $(grep -v '^#' packages.txt | grep -v '^$')
# install gh, uv, lazygit, starship, FiraCode Nerd Font per packages.txt comments
```

## Notes
- `fd-find` installs as `fdfind`; symlink: `ln -s $(which fdfind) ~/.local/bin/fd`
- Select "FiraCode Nerd Font" in your terminal for prompt icons to render.
- The sudoers file grants passwordless sudo — only enable on machines you trust.
