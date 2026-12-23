# Dotfiles

Managed with [yadm](https://yadm.io/) for both **macOS** and **Linux**.

## New machine setup

1. Install `yadm` (e.g. `brew install yadm` on macOS, or `pacman -S yadm` / `apt install yadm` on Linux).
2. Clone and bootstrap:

```bash
yadm clone git@github.com:jmfrees/dotfiles.git --bootstrap
# or via HTTPS if SSH keys aren't configured yet:
# yadm clone https://github.com/jmfrees/dotfiles.git --bootstrap
```

The bootstrap script (`~/.config/yadm/bootstrap`) will automatically set up:
- **mise** toolchains (`~/.config/mise/config.toml`)
- **Fish** plugins via `fisher` (`~/.config/fish/fish_plugins`)
- **worktrunk** Fish shell integration (`wt config shell install fish`)
- **Herdr** plugins (`thanhdat77/herdr-navigator`, `hhdebb/herdr-radar`)

### Machine-local / work overrides (untracked)
- **Fish:** drop any machine- or work-specific `.fish` files into `~/.config/fish/conf.d/` — Fish auto-sources them.
- **mise:** put per-machine tools in `~/.config/mise/config.local.toml` — mise layers it on top of `config.toml`.

### Tracking new files
`~/.gitignore` defaults to `*` (deny-all) to prevent leaking secrets or runtime files. Explicitly add files with:

```bash
yadm add -f <path>
yadm commit -m "..."
yadm push
```

## Neovim setup

Based on [LazyVim](https://www.lazyvim.org/) (requires Neovim > 0.9.0). Cloning with `yadm` installs the config into `~/.config/nvim/` automatically.

## Acknowledgements

Thank you to @gregdan3 for much of the initial content in the configs.
