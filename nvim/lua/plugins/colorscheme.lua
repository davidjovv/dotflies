return {
  -- Transparent background, handled natively by the colorscheme so that
  -- floats, sidebars and popups are covered too.
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
}
