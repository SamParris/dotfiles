return {
    "goolord/alpha-nvim",
    event = "VimEnter",
    config = function()
        local dashboard = require("alpha.themes.dashboard")

        -- 0x5350 = "SP" in hex (S = 0x53, P = 0x50)
        dashboard.section.header.val = {
            " ██████╗ ██╗  ██╗███████╗██████╗ ███████╗ ██████╗ ",
            "██╔═████╗╚██╗██╔╝██╔════╝╚════██╗██╔════╝██╔═████╗",
            "██║██╔██║ ╚███╔╝ ███████╗ █████╔╝███████╗██║██╔██║",
            "████╔╝██║ ██╔██╗ ╚════██║ ╚═══██╗╚════██║████╔╝██║",
            "╚██████╔╝██╔╝ ██╗███████║██████╔╝███████║╚██████╔╝",
            " ╚═════╝ ╚═╝  ╚═╝╚══════╝╚═════╝ ╚══════╝ ╚═════╝ ",
        }

        dashboard.section.buttons.val = {
            dashboard.button("f", "󰈞  Find file", "<cmd>Telescope find_files<cr>"),
            dashboard.button("t", "󰈬  Find text", "<cmd>Telescope live_grep<cr>"),
            dashboard.button("r", "󰋚  Recent files", "<cmd>Telescope oldfiles<cr>"),
            dashboard.button("n", "󰝒  New file", "<cmd>enew<cr>"),
            dashboard.button("c", "󰒓  Configuration", "<cmd>Telescope find_files cwd=" .. vim.fn.stdpath("config") .. "<cr>"),
            dashboard.button("q", "󰗼  Quit", "<cmd>qa<cr>"),
        }

        dashboard.section.footer.val = "Trust nothing. Verify everything."
        dashboard.section.footer.opts.hl = "Type"

        dashboard.config.layout[1].val = function ()
            return math.max(2, math.floor((vim.fn.winheight(0) - 21) / 2))            
        end

        require("alpha").setup(dashboard.config)
    end,
}
