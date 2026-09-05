-- Plugins LazyVim does not ship.
return {
  -- Multiple cursors
  { "mg979/vim-visual-multi", branch = "master", event = "VeryLazy" },

  -- Surround (LazyVim has no surround plugin by default)
  { "kylechui/nvim-surround", version = "*", event = "VeryLazy", opts = {} },

  -- vim-test (LazyVim's test extra is neotest instead)
  {
    "vim-test/vim-test",
    cmd = { "TestNearest", "TestFile", "TestSuite", "TestLast", "TestVisit" },
    keys = {
      { "<leader>t", "", desc = "+test" },
      { "<leader>tt", "<cmd>TestNearest<cr>", desc = "Test Nearest" },
      { "<leader>tf", "<cmd>TestFile<cr>", desc = "Test File" },
      { "<leader>ts", "<cmd>TestSuite<cr>", desc = "Test Suite" },
      { "<leader>tl", "<cmd>TestLast<cr>", desc = "Test Last" },
      { "<leader>tv", "<cmd>TestVisit<cr>", desc = "Test Visit" },
    },
  },
}
