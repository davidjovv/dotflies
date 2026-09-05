return {
  {
    "folke/snacks.nvim",
    opts = {
      -- Search hidden files (the old telescope setup used `rg --files --hidden`)
      picker = {
        sources = {
          files = { hidden = true },
          explorer = { hidden = true },
        },
      },
      dashboard = {
        preset = {
          header = [[
  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
]],
        },
      },
    },
    keys = {
      {
        "<leader>dD",
        function()
          Snacks.terminal("lazydocker")
        end,
        desc = "Lazydocker",
      },
    },
  },

  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        { "<leader>d", group = "docker" },
      },
    },
  },
}
