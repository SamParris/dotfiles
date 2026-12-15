return {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
        "MunifTanjim/nui.nvim",
        { "rcarriga/nvim-notify", opts = { render = "wrapped-compact", timeout = 3000 } },
    },
    opts = {
        routes = {
            -- Neovim 0.11 gives the :w message its own kind, which noice has no rule for
            { view = "notify", filter = { event = "msg_show", kind = "bufwrite" } },
            { view = "mini", filter = { event = "msg_show", kind = "undo" } },
        },
        commands = {
            history = {
                -- Noice's default history list, plus the :w message (bufwrite)
                filter = {
                    any = {
                        { event = "notify" },
                        { error = true },
                        { warning = true },
                        { event = "msg_show", kind = { "", "bufwrite" } },
                        { event = "lsp", kind = "message" },
                    },
                },
            },
        },
        lsp = {
            -- Draw language-server docs (K, completion docs) with Treesitter
            override = {
                ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                ["vim.lsp.util.stylize_markdown"] = true,
            },
        },
        presets = {
            bottom_search = false, -- / search uses the floating box too
            command_palette = true, -- suggestions sit right under the box
            long_message_to_split = true, -- long output opens in a split you can read
            lsp_doc_border = true, -- a border around K's docs, to match the rest
        },
    },
}
