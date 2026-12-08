return {
    "OXY2DEV/markview.nvim",
    lazy = false,
    -- For `nvim-treesitter` users.
    priority = 49,
    opts = {
        ---@type markview.config.preview
        preview = {
            enable = true,
            enable_hybrid_mode = true,
            modes = { "n", "no", "c" },
            hybrid_modes = { "n", "no", "c" },
            linewise_hybrid_mode = true,
        },
    },
}
