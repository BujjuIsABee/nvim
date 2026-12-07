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
        lua = { "stylua" },
        rust = { "rustfmt" },
    },
    format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
    },
    formatters = {
        stylua = {
            prepend_args = { "--call-parentheses", "None" },
        },
    },
}

-- Language servers
vim.pack.add {
    gh "neovim/nvim-lspconfig",
    gh "mason-org/mason.nvim",
}

require("mason").setup {
    ui = {
        border = "rounded",
    },
}

vim.lsp.enable "lua_ls"                   -- Lua
vim.lsp.enable "kotlin_lsp"               -- Kotlin
vim.pack.add { gh "mrcjkb/rustaceanvim" } -- Rust
