require("nvchad.configs.lspconfig").defaults()
local servers = { "html", "cssls", "clangd", "rust_analyzer" }
vim.lsp.enable(servers)

-- Configure rust-analyzer specific settings
vim.lsp.config.rust_analyzer = {
  settings = {
    ["rust-analyzer"] = {
      cargo = {
        allFeatures = true,
        loadOutDirsFromCheck = true,
        buildScripts = {
          enable = true,
        },
      },
      checkOnSave = true, -- Changed: just set to true
      check = {
        command = "clippy", -- Move clippy command here
      },
      procMacro = {
        enable = true,
      },
    },
  },
}
