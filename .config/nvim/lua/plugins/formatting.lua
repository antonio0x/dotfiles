-- Formateadores extra para conform.nvim (LazyVim ya trae lua, fish, sh)
return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        java = { "google-java-format" },
      },
    },
  },
}