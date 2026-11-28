local dap, dapui = require("dap"), require("dapui")
dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
  dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
  dapui.close()
end

vim.api.nvim_create_user_command("DapOpen", dapui.open, {})
vim.api.nvim_create_user_command("DapClose", dapui.close, {})

local dap_cmd = require("devcontainers").dap_cmd
dap.adapters.python = dap_cmd(
    "python",
    { "-m" , "debugpy.adapter" },
    { source_filetype = "python" }
)
dap.adapters.debugpy = dap.adapters.python
