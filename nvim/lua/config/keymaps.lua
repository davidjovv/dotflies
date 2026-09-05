-- Keymaps are automatically loaded on the VeryLazy event
-- Default LazyVim keymaps: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
--
-- Almost all of the old lua/core/keymaps.lua is already a LazyVim default.
-- Dropped on purpose:
--   <leader>e  -> was a diagnostic float, but neo-tree already claimed it.
--                 LazyVim maps line diagnostics to <leader>cd.
--   <leader>q  -> was :setloclist, but <leader>q is LazyVim's quit/session group.
--                 The location list is on <leader>xl / <leader>xL.
--   <leader>tt / <leader>tf -> now live on the vim-test spec (lua/plugins/test.lua).
local map = vim.keymap.set

-- Window splits with the <leader>w prefix (LazyVim only ships <leader>- and <leader>|)
map("n", "<leader>ww", "<C-W>p", { desc = "Other window", remap = true })
map("n", "<leader>w-", "<C-W>s", { desc = "Split window below", remap = true })
map("n", "<leader>w|", "<C-W>v", { desc = "Split window right", remap = true })
