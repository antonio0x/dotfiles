-- Highlighting especial para application.properties de Quarkus
local M = {}

function M.setup()
  -- Detectar application.properties de Quarkus y tratarlo como properties con treesitter
  vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = "application.properties",
    callback = function()
      -- Propiedades de Quarkus usan puntos como separadores, el ft properties ya lo maneja
      -- pero activamos treesitter para properties si está disponible
      vim.bo.filetype = "properties"
      pcall(vim.treesitter.start, 0, "properties")
    end,
  })
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    optional = true,
    opts = {
      ensure_installed = {
        "properties",
      },
    },
    config = function()
      M.setup()
    end,
  },
}