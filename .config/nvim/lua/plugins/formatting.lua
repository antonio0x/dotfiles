-- Extra formatters for conform.nvim (LazyVim already ships lua, fish, sh).
return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        java = { "google-java-format" },
      },
    },
  },

  -- formatters_by_ft alone does not install anything: without this the java
  -- formatter was declared but missing, so every :w on a .java file failed
  -- silently. Mason owns the binary.
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "google-java-format" } },
  },
}
