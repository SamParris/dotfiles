local map = vim.keymap.set

map("n", "<leader>w", "<cmd>write<cr>", {
    desc = "Save file"
})
map("n", "<leader>q", "<cmd>quit<cr>", {
    desc = "Quit"
})

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", {
    desc = "Find files"
})
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", {
    desc = "Find text"
})
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", {
    desc = "Find buffers"
})
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", {
    desc = "Find help"
})

-- Movement Keys
map("n", "<C-h>", "<C-w>h", {
    desc = "Move to left split"
})
map("n", "<C-j>", "<C-w>j", {
    desc = "Move to split below"
})
map("n", "<C-k>", "<C-w>k", {
    desc = "Move to split above"
})
map("n", "<C-l>", "<C-w>l", {
    desc = "Move to right split"
})

-- Split Keys
map("n", "<leader>\\", "<cmd>vsplit<cr>", {
    desc = "Split side by side"
})
map("n", "<leader>-", "<cmd>split<cr>", {
    desc = "Split stacked"
})
map("n", "<leader>x", "<cmd>close<cr>", {
    desc = "Close split"
})
