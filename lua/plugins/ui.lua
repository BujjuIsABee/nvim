-- Catppuccin
vim.pack.add { gh "catppuccin/nvim" }

require("catppuccin").setup {
    transparent_background = true,
    float = { transparent = true },
    color_overrides = {
        mocha = {
            -- swap blue and mauve
            blue = "#cba6f7",
            mauve = "#89b4fa",
        },
    },
    custom_highlights = function(colors)
        return {
            LineNr = { fg = colors.blue },
            LineNrAbove = { fg = colors.overlay1 },
            LineNrBelow = { fg = colors.overlay1 },
            SnacksIndent = { fg = colors.overlay0 },
            SnacksIndentScope = { fg = colors.blue },
            Whitespace = { fg = colors.surface2 },
            WinSeparator = { fg = colors.overlay0 },
            TabLineSel = { fg = colors.surface0, bg = colors.blue },
            TabLine = { fg = colors.text, bg = colors.surface0 },
            Pmenu = { bg = colors.surface0 },
            PmenuSel = { bg = colors.surface1 },
            DropBarMenuNormalFloat = { bg = colors.surface0 },
            DropBarMenuCurrentContext = { bg = colors.surface1 },
        }
    end,
    integrations = {
        dropbar = { enabled = true },
        noice = true,
        blink_cmp = { style = "bordered" },
        gitsigns = true,
    },
}

vim.cmd.colorscheme "catppuccin-mocha"

-- Cokeline
vim.pack.add {
    gh "willothy/nvim-cokeline",
    gh "nvim-tree/nvim-web-devicons",
}

local get_hex = require("cokeline.hlgroups").get_hl_attr

require("cokeline").setup {
    show_if_buffers_are_at_least = 2,
    components = {
        {
            text = "",
            fg = function(buffer)
                return buffer.is_focused and get_hex("TabLineSel", "bg") or get_hex("TabLine", "bg")
            end,
            bg = function(buffer)
                return buffer.is_first and "NONE" or get_hex("TabLine", "bg")
            end,
        },
        {
            text = function(buffer)
                return buffer.devicon.icon
            end,
            fg = function(buffer)
                return buffer.is_focused and get_hex("TabLineSel", "fg") or buffer.devicon.color
            end,
        },
        {
            text = function(buffer)
                return buffer.filename .. " "
            end,
            bold = function(buffer)
                return buffer.is_focused
            end,
        },
        {
            text = function(buffer)
                return buffer.is_modified and "" or "󰅖"
            end,
            on_click = function(_, _, _, _, buffer)
                Snacks.bufdelete(buffer)
            end,
            bg = function(buffer)
                return buffer.is_focused and get_hex("TabLineSel", "bg") or get_hex("TabLine", "bg")
            end,
        },
        {
            text = "",
            fg = function(buffer)
                return buffer.is_focused and get_hex("TabLineSel", "bg") or get_hex("TabLine", "bg")
            end,
            bg = function(buffer)
                return buffer.is_last and "NONE" or get_hex("TabLine", "bg")
            end,
        },
    },
}

vim.keymap.set("n", "<Tab>", "<Plug>(cokeline-focus-next)")
vim.keymap.set("n", "<S-Tab>", "<Plug>(cokeline-focus-prev)")
vim.keymap.set("n", "<leader>n", "<Plug>(cokeline-switch-next)")
vim.keymap.set("n", "<leader>p", "<Plug>(cokeline-switch-prev)")

-- Dropbar
vim.pack.add {
    gh "Bekaboo/dropbar.nvim",
    gh "nvim-telescope/telescope-fzf-native.nvim",
}

require("dropbar").setup()

-- Lualine
vim.pack.add {
    gh "nvim-lualine/lualine.nvim",
    gh "nvim-tree/nvim-web-devicons",
}

require("lualine").setup {
    options = {
        theme = "catppuccin-nvim",
        component_separators = "│",
        section_separators = { left = "", right = "" },
    },
    sections = {
        lualine_a = {
            {
                "mode",
                separator = { left = "", right = "" },
            },
        },
        lualine_c = {
            "filename",
        },
        lualine_x = {
            {
                "macro",
                fmt = function()
                    local reg = vim.fn.reg_recording()
                    if reg ~= "" then
                        return "Recording @" .. reg
                    end
                    return nil
                end,
                draw_empty = false,
            },
            "filetype",
        },
        lualine_z = {
            {
                "location",
                separator = { left = "", right = "" },
            },
        },
    },
}

vim.api.nvim_create_autocmd("RecordingEnter", {
    callback = function()
        require("lualine").refresh()
    end,
})
vim.api.nvim_create_autocmd("RecordingLeave", {
    callback = function()
        require("lualine").refresh()
    end,
})

-- Noice
vim.pack.add {
    gh "folke/noice.nvim",
    gh "MunifTanjim/nui.nvim",
}

require("noice").setup {
    lsp = {
        override = {
            ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
            ["vim.lsp.util.stylize_markdown"] = true,
            ["cmp.entry.get_documentation"] = true,
        },
        hover = {
            enabled = true,
        },
    },
    views = {
        hover = {
            border = {
                style = "rounded",
            },
            position = {
                row = 2,
            },
        },
    },
}

-- Gitsigns
vim.pack.add { gh "lewis6991/gitsigns.nvim" }

require("gitsigns").setup()

-- Marks
vim.pack.add { gh "chentoast/marks.nvim" }

require("marks").setup()
