vim.cmd("source ~/.vimrc")
vim.g.mapleader = '\\'
vim.g.maplocalleader = '\\'

vim.diagnostic.config({ virtual_text = true })

require("config.pack")
require("config.keymaps")
require("config.lsp")
require("config.dap")
