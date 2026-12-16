return {
    "christoomey/vim-tmux-navigator",
    cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight" },
    keys = {
        { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Move left (split or tmux pane)" },
        { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Move down (split or tmux pane)" },
        { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Move up (split or tmux pane)" },
        { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Move right (split or tmux pane)" },
    },
}
