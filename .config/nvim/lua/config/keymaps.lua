vim.keymap.set("t", "<Esc>", "<C-\\><C-N>")
vim.keymap.set({"t", "n", "x"}, "<C-H>", "<C-\\><C-N><C-W>h")
vim.keymap.set({"t", "n", "x"}, "<C-J>", "<C-\\><C-N><C-W>j")
vim.keymap.set({"t", "n", "x"}, "<C-K>", "<C-\\><C-N><C-W>k")
vim.keymap.set({"t", "n", "x"}, "<C-L>", "<C-\\><C-N><C-W>l")
vim.keymap.set("n", "<CR>", ":noh<CR><CR>", { silent = true })
vim.keymap.set({"t", "n", "x"}, "<C-Y>", "<C-\\><C-N>:tabprev<CR>")
vim.keymap.set({"t", "n", "x"}, "<C-O>", "<C-\\><C-N>:tabnext<CR>")

local telescope = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', telescope.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', telescope.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', telescope.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', telescope.help_tags, { desc = 'Telescope help tags' })

vim.keymap.set(
    'n',
    '<leader>d',
    function() vim.diagnostic.open_float({ focusable = true }) end,
    { desc = "Expand an Error into a float" }
)

vim.keymap.set('n', '<F5>', ':DapContinue<CR>')
vim.keymap.set('n', '<F17>', ':DapTerminate<CR>')
vim.keymap.set('n', '<F6>', ':DapPause<CR>')
vim.keymap.set('n', '<F9>', ':DapToggleBreakpoint<CR>')
vim.keymap.set('n', '<F45>', ':DapClearBreakpoints<CR>')
vim.keymap.set('n', '<F10>', ':DapStepOver<CR>')
vim.keymap.set('n', '<F11>', ':DapStepInto<CR>')
vim.keymap.set('n', '<F23>', ':DapStepOut<CR>')
