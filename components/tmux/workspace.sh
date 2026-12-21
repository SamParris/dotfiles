#!/usr/bin/env bash
# ws: open the ATLAS workspace in tmux, building it first if it isn't running (#133)
#
#   ┌────────────────────────┬──────────────┐
#   │                        │ run          │
#   │ Neovim                 ├──────────────┤
#   │                        │ logs         │
#   └────────────────────────┴──────────────┘

set -euo pipefail

session="atlas"
project="$HOME/projects/nexus-atlas"

# Build the workspace only if the session isn't already running
if ! tmux has-session -t "$session" 2>/dev/null; then
    # Pane 1, left: Neovim (started below), built at the window's real size (#146)
    tmux new-session -d -s "$session" -n code -c "$project" -x "$(tput cols)" -y "$(tput lines)"
    # Pane 2, right: run, 40% of the width
    tmux split-window -h -l 40% -t "$session:code.1" -c "$project"
    # Pane 3, under run: logs
    tmux split-window -v -t "$session:code.2" -c "$project"

    # Neovim and run get the project's venv; logs stays a plain shell
    tmux send-keys -t "$session:code.1" "source .venv/bin/activate && nvim" Enter
    tmux send-keys -t "$session:code.2" "source .venv/bin/activate" Enter

    # Start in Neovim
    tmux select-pane -t "$session:code.1"
fi

# Join the session (switch to it if we're already inside tmux)
if [ -n "${TMUX:-}" ]; then
    tmux switch-client -t "$session"
else
    tmux attach -t "$session"
fi
