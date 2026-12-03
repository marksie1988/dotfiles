# Dotfiles

Personal development environment config, managed with [yadm](https://yadm.io/).

## Supported platforms

- **macOS** (primary) — Homebrew for package installs.
- **Debian / Ubuntu** — `apt` + per-tool installers for packages not in apt (lazygit, delta).

Other distros may work but are not regularly tested.

## Install

```sh
# 1. Install yadm (and curl/git on a bare machine).
#    macOS:
brew install yadm
#    Debian/Ubuntu:
sudo apt install -y yadm curl git

# 2. Clone and bootstrap.
yadm clone --bootstrap https://github.com/marksie1988/dotfiles.git
```

The bootstrap (`.config/yadm/bootstrap`) installs zsh if it is missing, makes it your login shell, then launches it.
That first zsh launch runs `.zsh/zshrc_manager.sh`, which installs the rest of the tooling (starship, herdr, and so on).
If you cloned without `--bootstrap`, run `yadm bootstrap` afterwards.

On first launch, the bootstrap runs installers in `.zsh/installers/` in parallel. Progress is logged to `~/.zsh/logs/setup.log`. A marker at `~/.zsh/.setup_done` prevents re-running — delete it or pass `--setup` to re-run.

Setup steps re-run automatically when their files change.
Checksums are kept in `~/.zsh/.stamp_tools` (installers and `config.sh`) and `~/.zsh/.stamp_macos` (`macos_defaults.sh`).
Delete a stamp to force that step to run again on the next shell start.

Daily runs check for upstream dotfile updates via `yadm fetch --tags` at most once every 24h.

## What's in here

| Path | What |
|------|------|
| `.zshrc` | Entry point, sources `.zsh/zshrc_manager.sh`. |
| `.zsh/` | Modular shell config: aliases, functions, exports, plugins, keybindings. |
| `.zsh/installers/` | Per-tool install scripts. Follow the `install_<tool>` function pattern. |
| `.gitconfig` | Git config, delta diff rendering, fzf-backed aliases (`git a`, `git df`, `git find`). |
| `.tmux.conf` | tmux config, Rose Pine Moon theme, prefix `Ctrl+t`. |
| `.config/k9s/` | k9s config and Rose Pine Moon skin. |
| `.config/nvim/` | Neovim config (kickstart-style, lazy.nvim). |
| `.config/ghostty/` | Ghostty terminal config, Rose Pine Moon theme. |
| `.config/yadm/bootstrap` | Post-clone bootstrap: installs zsh, sets it as the login shell, launches it. |
| `.config/herdr/` | herdr config, Rose Pine theme. |
| `.config/bat/` | bat config. |
| `.config/starship.toml` | Starship prompt. |
| `.ripgreprc` | ripgrep defaults (smart-case, hidden, ignore .git). |
| `SHORTCUTS.md` | Full alias/keybinding reference. |
| `AGENTS.md` | Rules for AI agents working in this repo. |

## Secrets / local overrides

Put machine-specific secrets in `~/.env.local` (gitignored). It's sourced at the top of `~/.zshrc`:

```sh
export ANTHROPIC_API_KEY=...
export GITHUB_TOKEN=...
export TMUX_AUTOSTART=1   # opt in to tmux auto-attach
```

## Contributing / linting

```sh
# Local
pre-commit install           # run shellcheck + shfmt + zsh -n on commit

# Manual
shellcheck .zsh/*.sh .zsh/installers/*.sh
for f in .zsh/**/*.sh(.); do zsh -n "$f"; done
```

CI runs the same checks on push / PR (`.github/workflows/lint.yml`).

## License

[CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). Copyright © [Total Debug](https://totaldebug.uk).
