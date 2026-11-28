-- telescope
vim.pack.add({
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-lua/plenary.nvim",
    { src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim", build = "make" }
})
require("telescope").setup({})

-- which-key
vim.pack.add({
    "https://github.com/folke/which-key.nvim",
    "https://github.com/nvim-mini/mini.icons",
    "https://github.com/nvim-tree/nvim-web-devicons",
})
require("which-key").setup({})

-- dap
vim.pack.add({
    "https://github.com/rcarriga/nvim-dap-ui",
    "https://github.com/mfussenegger/nvim-dap",
    "https://github.com/nvim-neotest/nvim-nio",
})
require("dapui").setup({
    layouts = {
        {
            elements = {
                { id = "scopes", size = 0.25 },
                { id = "breakpoints", size = 0.25 },
                { id = "stacks", size = 0.25 },
                { id = "watches", size = 0.25 }
            },
            size = 40,
            position = "left"
        },
        {
            elements = {
                "repl",
            },
            size = 0.25,
            position = "bottom"
        }
    }
})

-- mason
vim.pack.add({
    "https://github.com/mason-org/mason.nvim",
})

-- lsp
require("mason").setup()
vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason-lspconfig.nvim",
})
require("mason-lspconfig").setup({
    ensure_installed = {
        "clangd",
        "lua_ls",
        "marksman",
        "texlab",
        "vimls",
        "pylsp",
    },
})

-- devcontainers
vim.pack.add({
    { src = "https://github.com/toolman8924/devcontainers.nvim", branch = "debug-adapter-protocol" },
    "https://github.com/toolman8924/netman.nvim",
})
require("devcontainers").setup({
    docker_cmd = "podman",
})
