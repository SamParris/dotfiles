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

-- Pane Resize
map("n", "<C-Left>", "<cmd>vertical resize -5<cr>", {
    desc = "Make split narrower"
})
map("n", "<C-Right>", "<cmd>vertical resize +5<cr>", {
    desc = "Make split wider"
})
map("n", "<C-Up>", "<cmd>resize +5<cr>", {
    desc = "Make split taller"
})
map("n", "<C-Down>", "<cmd>resize -5<cr>", {
    desc = "Make split shorter"
})
map("n", "<leader>=", "<C-w>=", {
    desc = "Make splits equal"
})

-- Code (language server)
map("n", "gd", vim.lsp.buf.definition, {
    desc = "Go to definition"
})
map("n", "<leader>cr", vim.lsp.buf.rename, {
    desc = "Rename"
})
map("n", "<leader>ca", vim.lsp.buf.code_action, {
    desc = "Code action"
})
map("n", "<leader>cd", "<cmd>Telescope diagnostics bufnr=0<cr>", {
    desc = "Diagnostics in this file"
})
