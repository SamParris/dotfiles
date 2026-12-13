return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons",
    },
    lazy = false,
    keys = {
        { "<leader>e", "<cmd>Neotree toggle float<cr>", desc = "File explorer (float)" },
        { "<leader>E", "<cmd>Neotree toggle left<cr>", desc = "File explorer (sidebar)" },
        { "<leader>o", "<cmd>Neotree toggle document_symbols right<cr>", desc = "Outline" },
    },
    opts = {
        sources = { "filesystem", "buffers", "git_status", "document_symbols" },
    },
}
