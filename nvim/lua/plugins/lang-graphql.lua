-- GraphQL support (LazyVim has no graphql extra).
--
-- * treesitter parser for .graphql / .gql / .graphqls (nvim already maps those filetypes)
-- * graphql-language-service-cli for completion, validation and go-to-definition.
--   It only attaches when the project has a GraphQL config file
--   (.graphqlrc*, .graphql.config.*, graphql.config.*), so it never fights vtsls.
-- * formatting comes from the prettier extra, which already lists graphql.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "graphql" } },
  },

  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "graphql-language-service-cli" } },
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        graphql = {
          filetypes = { "graphql", "typescriptreact", "javascriptreact", "typescript", "javascript" },
        },
      },
    },
  },
}
