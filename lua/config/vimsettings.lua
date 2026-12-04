
vim.opt.hidden = true
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.hlsearch = true
vim.g.rainbow_active = 1
vim.opt["tabstop"] = 8
vim.opt["shiftwidth"] = 4
vim.opt.expandtab = true
vim.opt.softtabstop = 0
vim.opt.grepprg = "rg --vimgrep --smart-case --follow"

vim.g.mapleader = "\\"
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set("n", "<leader>f", vim.cmd.Files)
vim.keymap.set("n", "<leader>F", vim.cmd.Rg)
vim.api.nvim_create_user_command(
  "EditHere",
  function(command_args)
    local directory = vim.fn.expand("%:p:h") .. "/"
    vim.cmd.edit(directory .. command_args.args)
  end,
  { nargs = 1 }
)
