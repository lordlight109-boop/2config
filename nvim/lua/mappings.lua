require "nvchad.mappings"
local map = vim.keymap.set

map("i", "jk", "<ESC>")

map("n", "<leader>cv", function()
  require("crates").show_versions_popup()
end, { desc = "Show crate versions" })

map("n", "<leader>cf", function()
  require("crates").show_features_popup()
end, { desc = "Show crate features" })

map("n", "<leader>cu", function()
  require("crates").update_crate()
end, { desc = "Update crate" })

map("n", "<leader>cU", function()
  require("crates").upgrade_crate()
end, { desc = "Upgrade crate" })

map("n", "<leader>ca", function()
  require("crates").update_all_crates()
end, { desc = "Update all crates" })
