return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      local bun = vim.fn.exepath("bun")
      if bun == "" then
        return
      end

      -- Keep Mason's packages; only replace the JavaScript runtime.
      local bin = vim.fn.stdpath("data") .. "/mason/bin/"
      local commands = {
        bashls = { "bash-language-server", "start" },
        cssls = { "vscode-css-language-server", "--stdio" },
        html = { "vscode-html-language-server", "--stdio" },
        jsonls = { "vscode-json-language-server", "--stdio" },
        yamlls = { "yaml-language-server", "--stdio" },
        vtsls = { "vtsls", "--stdio" },
      }

      opts.servers = opts.servers or {}
      for name, args in pairs(commands) do
        opts.servers[name] = opts.servers[name] or {}
        opts.servers[name].cmd = { bun, "run", "--bun", bin .. args[1], args[2] }
      end
    end,
  },
}
