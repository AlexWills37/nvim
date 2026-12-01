return {
    "nvim-tree/nvim-tree.lua",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    opts = {
        renderer = {
            hidden_display = "all",
        },
        actions = {
            open_file = {
                quit_on_open = true,
            },
        },
    },
    config = function(_, opts)
        local nvimtree = require("nvim-tree")

        vim.g.loaded_netrw =1
        vim.g.loaded_netrwPlugin = 1

        nvimtree.setup(opts)

        vim.keymap.set("n", "<leader>e", vim.cmd.NvimTreeToggle)
    end
}
        

