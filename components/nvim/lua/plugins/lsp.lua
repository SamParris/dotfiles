return {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
    },
    opts = {
        ensure_installed = { "lua_ls", "basedpyright", "ruff" },
    },
    config = function(_, opts)
        -- Same strictness as VS Code's default: real problems, not missing type hints.
        -- A project can still set its own level in pyproject.toml.
        vim.lsp.config("basedpyright", {
            settings = {
                basedpyright = {
                    analysis = {
                        typeCheckingMode = "standard",
                        autoImportCompletions = false, -- add imports deliberately with Space ca
                    },
                },
            },
        })

        require("mason-lspconfig").setup(opts)
    end,
}
