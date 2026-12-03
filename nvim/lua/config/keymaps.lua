-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local function terminal_in_explorer_dir()
  local explorer = Snacks.picker.get({ source = "explorer" })[1]
  local cwd = explorer and explorer:dir() or LazyVim.root()
  Snacks.terminal.focus(nil, { cwd = cwd })
end

vim.keymap.set({ "n", "t" }, "<C-/>", terminal_in_explorer_dir, { desc = "Terminal (Explorer Dir)" })
vim.keymap.set({ "n", "t" }, "<C-_>", terminal_in_explorer_dir, { desc = "which_key_ignore" })
