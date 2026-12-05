# Spec

What this repo is for, the decisions behind it, and the order it's being built in. Agreed on 2026-12-05.

## Purpose

One repo that makes every machine I work on look and behave the same, built as a hands-on project for learning Python and Neovim.

## Principles

1. **Best practice by default.** Any exception is chosen deliberately and written down here.
2. **Same app, same experience.** If an app runs on a machine, it looks and behaves the same there.
3. **Personal only, public repo.** No secrets, no work tooling, no internal host names or addresses.
4. **Step by step.** Small changes, each one a learning step.
5. **Nothing half-broken.** The new Python installer grows alongside the old scripts and replaces each part only when it works.

## Workflow

Every change: **issue → branch → change → commit → push → pull request → review → merge.**

- Work is tracked as GitHub issues, grouped into milestones that follow the build order below.
- Branch names: `<type>/<issue>-<short-name>`, for example `fix/60-cursorline`.
- Commits and pull requests include `Fixes #N` so the issue closes on merge.
- `main` is protected: changes only arrive through pull requests, squash-merged, with linear history. Merged branches are deleted automatically.

## Machines

| Machine | Role | Profile |
|---|---|---|
| Windows PC | Main machine | Full (Windows) |
| Arch laptop | Secondary. **Neovim-only on purpose** (no VS Code), for practice | Full (Linux desktop) |
| Homelab VM | Development and production for a homelab project | Terminal only, for my own user |
| Other homelab VMs | Not used in a terminal yet | None for now; terminal or shell-only later |

## What each machine gets

| | PC | Laptop | Homelab VM |
|---|---|---|---|
| WezTerm | ✓ | ✓ | |
| Shell config | PowerShell profile | bash | bash |
| Oh My Posh prompt | ✓ | ✓ | ✓ |
| Neovim | ✓ | ✓ | ✓ |
| git config (identity + SSH signing) | ✓ | ✓ | ✓ |
| SSH config (public defaults) | ✓ | ✓ | |
| VS Code settings, keybindings, extensions | ✓ | | |
| Font: JetBrainsMono Nerd Font | ✓ | ✓ | |
| Hyprland, hyprlock, hyprpaper, Waybar, Dunst | | ✓ | |

## Decisions

- **Theme: Tokyo Night Storm everywhere**: WezTerm, Neovim, VS Code, Oh My Posh, Waybar, Hyprland, hyprlock. The palette is defined once in the repo, and apps without a built-in Storm theme get their colours from it.
- **Keybindings:** each app's keys are the same on every machine. Shared keys across apps (a common leader key, `h/j/k/l` between Neovim, WezTerm and Hyprland) come later, once Neovim is familiar.
- **VS Code:** managed by the repo (settings, keybindings, extensions list). Built-in Settings Sync is turned off for those.
- **PowerShell:** the profile holds aliases, PSReadLine settings, the prompt and general helpers (`mkcd`, `touch`, `dot`). Work tooling lives in its own private repo, and the profile loads it only if it's installed.
- **Installer: Python, run by [`uv`](https://docs.astral.sh/uv/).** `install.ps1` and `install.sh` become small wrappers that make sure `uv` is there and hand over. A manifest says which components each machine gets.
- **Tool installs:** user-level only (`~/.local/bin`), no sudo. Versions pinned in the repo, downloads checked against a checksum, no `curl | bash`, and easy to remove. Anything system-level is installed by hand and only checked for by the installer.
- **SSH config:** the public `~/.ssh/config` holds safe defaults only (1Password agent, agent forwarding off, keep-alives) and ends with `Include ~/.ssh/config.d/*`. Host entries stay private and never enter the repo.
- **git:** GitHub noreply email. Commits signed with an SSH key through the 1Password agent, so no private key is ever stored on a server.
- **Machine-specific and private settings** live in gitignored local files (`*.local`, `~/.ssh/config.d/`).

## Not now

- A dedicated development VM.
- WSL2 on the PC.
- Moving day-to-day editing from VS Code to Neovim.
- Work machines.
- Shared keybindings across apps.

## Build order

Each step is a GitHub milestone.

1. **Housekeeping:** fix bugs from the review, README and spec, issue templates, protect `main`.
2. **Quick wins:** git identity and signing, SSH config, Tokyo Night Storm, Dunst, small Hyprland and Waybar fixes.
3. **Neovim:** learn it on the laptop; add LSP, completion and formatting for Python.
4. **Python installer:** `uv` project, manifest, linking with backups and `--dry-run`, machine profiles.
5. **Tool installs** with pinned versions and checksums, and the homelab VM profile.
6. **Theme and VS Code:** palette templating and VS Code settings.
7. **Tests and CI:** pytest, and GitHub Actions on Ubuntu and Windows.
8. **`dotfiles doctor`:** a health check of tools, links, font and versions.
