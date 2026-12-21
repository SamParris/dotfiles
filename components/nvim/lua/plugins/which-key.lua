return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        spec = {
            { "<leader>f", group = "Find" },
            { "<leader>c", group = "Code" },
            { "<leader>d", group = "Database" },
        },
    },
}
