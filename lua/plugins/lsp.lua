-- Blink
vim.pack.add {
    gh "saghen/blink.cmp",
    gh "saghen/blink.lib",
}

local cmp = require "blink.cmp"
cmp.build():pwait()
cmp.setup()

-- Conform
vim.pack.add { gh "stevearc/conform.nvim" }

require("conform").setup {
    formatters_by_ft = {
        kotlin = { "ktlint" },
        lua = { "stylua" },
        rust = { "rustfmt" },
    },
    format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
    },
    formatters = {
        stylua = {
            prepend_args = {
                "--indent-type",
                "Spaces",

                "--indent-width",
                "4",

                "--call-parentheses",
                "None",
            },
        },
    },
}

-- Mason
vim.pack.add { gh "mason-org/mason.nvim" }

require("mason").setup {
    ui = {
        border = "rounded",
    },
}

-- Tiny Inline Diagnostic
vim.pack.add { gh "rachartier/tiny-inline-diagnostic.nvim" }

require("tiny-inline-diagnostic").setup {
    preset = "powerline",
}

vim.diagnostic.config {
    virtual_text = false,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "●",
            [vim.diagnostic.severity.WARN] = "●",
            [vim.diagnostic.severity.INFO] = "●",
            [vim.diagnostic.severity.HINT] = "●",
        },
    },
}

-- Trouble
vim.pack.add { gh "folke/trouble.nvim" }

require("trouble").setup {
    auto_close = true,
}

vim.keymap.set("n", "<leader>d", "<cmd>Trouble diagnostics toggle<cr>")

-- Language servers --

vim.pack.add { gh "neovim/nvim-lspconfig" }

-- Kotlin
vim.lsp.enable "kotlin_lsp"

-- Lua
vim.lsp.enable "lua_ls"
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            workspace = {
                library = {
                    vim.env.VIMRUNTIME,
                },
            },
        },
    },
})

-- Rust
vim.pack.add { gh "mrcjkb/rustaceanvim" }
