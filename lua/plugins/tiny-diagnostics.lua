return {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy",
    priority = 1000,
    opts = {
        preset = "simple",
        multilines = {
            enabled = true,
            always_show = true,
        },
        show_all_diags_on_cursorline = true,
        blend = {
            factor = 0.22,
        },
    },
    config = function(_, opts)
        require('tiny-inline-diagnostic').setup(opts)
    end
}

