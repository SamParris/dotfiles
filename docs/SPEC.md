# Spec

What this repo is for, the decisions behind it, and the order it's being built in. Agreed on 2026-12-05.

## Purpose

One repo that makes every machine I work on look and behave the same, built as a hands-on project for learning Python and Neovim.

**End goal: a development workspace on the homelab VM.** Reached over SSH from WezTerm and kept in a tmux session that survives disconnects, it holds Neovim (splits, file tree, tabs, git signs, full Python support) alongside terminals and rendered docs, with the same movement keys everywhere. It replaces VS Code Remote-SSH for my homelab project. An AI assistant can sit alongside it, but never runs on a production machine.

## Principles

1. **Best practice by default.** Any exception is chosen deliberately and written down here.
2. **Same app, same experience.** If an app runs on a machine, it looks and behaves the same there.
3. **Personal only, public repo.** No secrets, no work tooling, no internal host names or addresses.
4. **Step by step.** Small changes, each one a learning step.
5. **Nothing half-broken.** The new Python installer grows alongside the old scripts and replaces each part only when it works.
6. **Only what serves the end goal or the machines in use.** Anything else is removed, not parked.

## Workflow

Every change: **issue → branch → change → commit → push → pull request → review → merge.**

- Work is tracked as GitHub issues, grouped into milestones that follow the build order below.
- Branch names: `<type>/<issue>-<short-name>`, for example `fix/60-cursorline`.
- Commits and pull requests include `Fixes #N` so the issue closes on merge, or `Part of #N` when there's more to do.
- `main` is protected: changes only arrive through pull requests, squash-merged, with linear history. Merged branches are deleted automatically.
- Commits are signed and use a noreply email address.

## Machines

| Machine | Role | Profile |
|---|---|---|
| Windows PC | Main machine | Full (Windows) |
| Arch laptop | Secondary. **Neovim-only on purpose** (no VS Code), for practice | Full (Linux desktop) |
| Homelab VM | Development and production for a homelab project; home of the workspace | Terminal only, for my own user |
| Other homelab VMs | Not used in a terminal yet | None for now; terminal or shell-only later |

## What each machine gets

| | PC | Laptop | Homelab VM |
|---|---|---|---|
| WezTerm (panes and tabs) | ✓ | ✓ | |
| Shell config | PowerShell profile | bash | bash |
| Oh My Posh prompt | ✓ | ✓ | ✓ |
| Neovim | ✓ | ✓ | ✓ |
| tmux | | | ✓ |
| git config (identity + SSH signing) | ✓ | ✓ | ✓ |
| SSH config (public defaults) | ✓ | ✓ | |
| VS Code settings, keybindings, extensions | ✓ | | |
| Font: JetBrainsMono Nerd Font | ✓ | ✓ | |
| Hyprland, hyprlock, hyprpaper, Waybar, Dunst | | ✓ | |

## Decisions

- **Theme: Tokyo Night Storm everywhere**: WezTerm, Neovim, VS Code, Oh My Posh, tmux, Waybar, Hyprland, hyprlock. The palette is defined once in the repo, and apps without a built-in Storm theme get their colours from it.
- **Keybindings:** each app's keys are the same on every machine, and moving between splits and panes uses the same `h/j/k/l` directions in Neovim, WezTerm and tmux. WezTerm's leader is `Ctrl+a`; tmux keeps its own prefix so the two never clash.
- **VS Code:** managed by the repo (settings, keybindings, extensions list). Built-in Settings Sync is turned off for those.
- **PowerShell:** the profile holds aliases, PSReadLine settings, the prompt and general helpers (`mkcd`, `touch`, `dot`).
- **Installer: Python, run by [`uv`](https://docs.astral.sh/uv/).** `install.ps1` and `install.sh` become small wrappers that make sure `uv` is there and hand over. A manifest says which components each machine gets.
- **Tool installs:** user-level only (`~/.local/bin`), no sudo. Versions pinned in the repo, downloads checked against a checksum, no `curl | bash`, and easy to remove. Anything system-level is installed by hand and only checked for by the installer.
- **SSH config:** the repo holds `Host *` defaults only (agent forwarding off, only the named key offered, keep-alives, hashed known hosts). Each machine's `~/.ssh/config` includes its private `~/.ssh/config.d/*` **first** and the repo's defaults second, because SSH keeps the first value it finds. Host entries never enter the repo; keys are chosen by their public half, and private keys stay in 1Password.
- **git:** the repo holds the shared identity (noreply email) and signing settings; each machine's `~/.gitconfig` includes it and adds only its editor and signing program. Commits are signed with an SSH key through the 1Password agent, so no private key is ever stored on a server.
- **Machine-specific and private settings** stay on the machine: each machine's own `~/.gitconfig` and `~/.ssh/config`, `~/.ssh/config.d/`, and gitignored `*.local` files.
- **Line endings:** LF everywhere, enforced by `.gitattributes`.

## Not now

- A dedicated development VM.
- WSL2 on the PC.

## Build order

Each step is a GitHub milestone.

1. **Housekeeping:** fix bugs from the review, README and spec, issue templates, protect `main`.
2. **Quick wins:** git identity and signing, SSH config, Tokyo Night Storm, Dunst, small Hyprland and Waybar fixes.
3. **Neovim:** add LSP, completion and formatting for Python.
4. **Python installer:** `uv` project, manifest, linking with backups and `--dry-run`, machine profiles.
5. **Tool installs** with pinned versions and checksums, and the homelab VM profile.
6. **Theme and VS Code:** palette templating and VS Code settings.
7. **Tests and CI:** pytest, and GitHub Actions on Ubuntu and Windows.
8. **`dotfiles doctor`:** a health check of tools, links, font and versions.
9. **The workspace:** Neovim file tree, buffer line, git signs and terminal; WezTerm panes and tabs; tmux on the homelab VM; shared movement keys; rendered Markdown; then switching day-to-day development to it.
