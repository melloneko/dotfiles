-- LunarVim user configuration (~/.config/lvim/config.lua).
-- Managed declaratively from nixos-config/config/lvim/config.lua.

lvim.colorscheme = "tokyonight"

lvim.leader = "space"

lvim.log = {
  level = "warn",
}

lvim.format_on_save = {
  enabled = true,
  pattern = { "*.lua", "*.nix", "*.py", "*.rs", "*.js", "*.ts", "*.json" },
}

lvim.builtin.treesitter = {
  ensure_installed = { "lua", "nix", "python", "rust", "javascript", "typescript", "json", "bash" },
}

lvim.lsp = {
  automatic_setup = true,
}

-- Space + e toggles the file tree, matching the old NvChad mapping.
lvim.keys.normal_mode = {
  ["<leader>e"] = "<cmd>LvimToggleTree<cr>",
}

lvim.plugins = {}
