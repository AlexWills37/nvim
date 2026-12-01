return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    version = false,
    lazy = false,
    opts = {
        indent = { enable = true },
        highlight = { enable = true },
        folds = { enable = true },
        ensure_installed = {
            "c",
            "diff",
            "html",
            "lua",
            "luadoc",
            "markdown",
            "markdown_inline",
            "python",
            "regex",
            "vim",
            "vimdoc",
            "swift",
            "go",
        },
        sync_install = false,
        auto_install = true,
        additional_vim_regex_highlighting = false,
    },
    config = function(_, opts)
        require("nvim-treesitter").setup(opts)
        vim.cmd('TSUpdate')
    end,
    build = ":TSUpdate"
}

