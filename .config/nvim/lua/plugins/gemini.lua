return {
  "jonroosevelt/gemini-cli.nvim",
  -- Solo cargar si la CLI existe: si no, el plugin pregunta "Install it now? (y/n)"
  -- en cada arranque y bloquea Neovim (en especial en modo headless).
  cond = function()
    return vim.fn.executable("gemini") == 1
  end,
  config = function()
    require("gemini").setup()
  end,
}
