local lsp_cmd = require('devcontainers').lsp_cmd
vim.lsp.config('clangd', { cmd = lsp_cmd({ 'clangd' }) })
vim.lsp.config('pylsp', { cmd = lsp_cmd({ 'pylsp' }) })

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('my.lsp', {}),
    callback = function(ev)
        local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
        -- Enable auto-completion. Note: Use CTRL-Y to select an item. |complete_CTRL-Y|
        if client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, ev.buf, {autotrigger = true})
        end
    end,
})

vim.lsp.config( "lua_ls", {
    settings = {
        Lua = {
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
            },
            runtime = {
                version = "LuaJIT",
            },
        },
    },
})
