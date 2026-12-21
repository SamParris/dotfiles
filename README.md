# dotfiles

My terminal, editor and desktop configuration, kept the same across a Windows PC, an Arch Linux laptop and a homelab VM.

It's also a learning project: the installer is being rewritten in Python, and Neovim is replacing VS Code on the laptop. The plan, the decisions behind it and the build order are in **[docs/SPEC.md](docs/SPEC.md)**.

## What's in it

| Component | Windows | Linux | Notes |
|---|:---:|:---:|---|
| PowerShell profile | ✓ | | Aliases, PSReadLine, prompt, small helpers (`touch`, `mkcd`, `dot`) |
| Bash | | ✓ | Loads the prompt |
| Oh My Posh | ✓ | ✓ | Prompt theme |
| WezTerm | ✓ | ✓ | Terminal; picks PowerShell or Bash by OS |
| Neovim | ✓ | ✓ | lazy.nvim, Telescope, Treesitter, LSP (Lua, Python), completion, format on save, start screen, Tokyo Night |
| Hyprland, hyprlock, hyprpaper, Waybar | | ✓ | Laptop desktop |
| git | ✓ | ✓ | Shared identity and SSH commit signing; each machine's `~/.gitconfig` includes the repo file |
| SSH | ✓ | ✓ | Safe defaults for every host; host entries stay private in `~/.ssh/config.d/` |

## Install

Clone to `~/.dotfiles`. Some paths currently assume that location.

### Windows (PowerShell 7)

```powershell
git clone https://github.com/SamParris/dotfiles.git $HOME\.dotfiles
cd $HOME\.dotfiles
.\bootstrap\Install.ps1 -Backup -Verbose
```

This installs the PowerShell profile loader, the WezTerm config and the Terminal-Icons module. Run a single part with `-PSProfile`, `-WezTerm` or `-Modules`.

- Creating symbolic links needs **Developer Mode** turned on (Settings → System → For developers) or an elevated prompt.
- Neovim's config isn't linked by the installer yet. Link `%LOCALAPPDATA%\nvim` to `components\nvim` by hand.

### Linux

```bash
git clone https://github.com/SamParris/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./bootstrap/install.sh
```

This runs every `components/*/setup.sh`: it links each config into `~/.config` (backing up anything already there), adds the Bash loader to `~/.bashrc`, and installs Oh My Posh if it's missing. It includes the Hyprland and Waybar configs, so it's meant for the laptop for now.

Both installers are being replaced by a single Python installer (#71).

## Everyday use

- **After editing the PowerShell profile:** run `. $PROFILE` to load the changes into the current session, or open a new WezTerm tab (`Ctrl+Shift+T`) for a clean start.
- **After editing WezTerm's config:** `Ctrl+Shift+R` reloads it.
- **Open the repo in VS Code** from PowerShell: `dot`.

- **WezTerm panes and tabs:** press `Ctrl+a`, then:

  | Key | Action |
  |---|---|
  | `\` / `-` | split side by side / top and bottom |
  | `h` `j` `k` `l` | move to the pane left / down / up / right |
  | arrow keys | resize the current pane |
  | `z` | zoom the current pane (again to restore) |
  | `x` | close the current pane (asks if something's running) |
  | `c` | new tab |
  | `n` / `p` | next / previous tab |
  | `1`–`9` | go to tab N |
  | `Ctrl+a` | send a real `Ctrl+a` |

  New panes and tabs open in the current folder (Oh My Posh reports it to WezTerm).

- **ATLAS workspace (ATL-01):** `ws` opens the `atlas` tmux session, building it first if it isn't running: Neovim on the left, a `run` shell (venv active) top right and a `logs` shell bottom right. `Ctrl+h/j/k/l` moves between them, `Ctrl+b z` zooms a pane, and `Ctrl+b d` leaves it all running. Set up once with `ln -s ~/.dotfiles/components/tmux/workspace.sh ~/.local/bin/ws`.
- **Neovim:** press `Space` and wait to see your keys. Splits use the same keys as WezTerm, with `Space` first: `Space \` / `Space -` to split, `Ctrl+h/j/k/l` to move (on ATL-01 they carry on into tmux panes and back), hold `Ctrl+arrows` to resize, `Space =` to even them out, `Space x` to close. Inside tmux, clear the screen with `Ctrl+b` then `Ctrl+l`.
- **Files and outline:** `Space e` opens the file explorer as a float, `Space E` as a sidebar, and `Space o` shows an outline of the current file (functions, classes) from the language server.
- **Python imports:** accepting a completion never adds an import. When a name isn't imported, `Space ca` offers the import so you choose it.
- **Command line and messages:** `:` and `/` open a floating box with suggestions underneath; messages show as notifications in the corner and fade after 3 seconds.
- **Brackets and quotes close themselves:** typing `(`, `[`, `{`, `"` or `'` adds the closing one with the cursor in between; typing the closing one steps over it, and Backspace in an empty pair removes both.
- **Neovim plugins:** in the `:Lazy` window, only press `q`. `U` updates every plugin at once; updates are a deliberate change of their own. To update one plugin on purpose, run `:Lazy update <name>` and commit `lazy-lock.json`.
- **Saving formats the file:** ruff for Python (imports sorted, then formatted), and trailing spaces removed everywhere else. `:ConformInfo` shows what will run.
- **Text search** (`Space fg`, and `t` on the start screen) needs [ripgrep](https://github.com/BurntSushi/ripgrep). On Windows: `winget install --id BurntSushi.ripgrep.MSVC --exact`.
- **SQL and databases:** `Space db` opens the database panel (add a connection there, for example `sqlite:` followed by the path to a practice database), `Space dr` runs the query in a `.sql` file (or just the selected lines) and `Space ds` saves it for later. Saving a file never runs it. Needs the `sqlite3` program; on Ubuntu: `sudo apt install sqlite3`. Connections and saved queries stay on each machine, never in this repo.
- **Git signs in the prompt** (Octicons, after the branch name; each shows a count and only appears when there's something to count):

  | Icon | Means |
  |---|---|
  | branch | the current branch |
  | question mark in a circle | untracked files (new, not added yet) |
  | square with a dot | modified, not staged |
  | square with a minus | deleted, not staged |
  | square with a plus | staged, ready to commit |
  | stack | stashes on the shelf (`git stash list`) |
  | arrow up / arrow down | commits ahead of / behind GitHub |

## Layout

```text
bootstrap/     Install scripts (Windows and Linux) and shared helpers
components/    One folder per app, each with its config and, on Linux, a setup.sh
docs/          The spec
.github/       Issue templates
```

## Contributing

It's a personal repo, but the work is tracked in the open: see the [issues](https://github.com/SamParris/dotfiles/issues) and [milestones](https://github.com/SamParris/dotfiles/milestones). Changes go through pull requests; `main` is protected.
