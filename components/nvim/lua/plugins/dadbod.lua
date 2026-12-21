return {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
        { "tpope/vim-dadbod", lazy = true },
        { "kristijanhusak/vim-dadbod-completion", ft = { "sql" }, lazy = true },
    },
    cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
    keys = {
        { "<leader>db", "<cmd>DBUIToggle<cr>", desc = "Database panel" },
        { "<leader>dr", "<Plug>(DBUI_ExecuteQuery)", mode = { "n", "v" }, ft = "sql", remap = true, desc = "Run query" },
        { "<leader>ds", "<Plug>(DBUI_SaveQuery)", ft = "sql", remap = true, desc = "Save query" },
    },
    init = function()
        vim.g.db_ui_use_nerd_fonts = 1
        -- Never run a query when saving: a DELETE in the file would run on :w
        vim.g.db_ui_execute_on_save = 0
        -- Turn off the plugin's own Space keys in SQL files (Space E clashes with the sidebar)
        vim.g.db_ui_disable_mappings_sql = 1
    end,
}
