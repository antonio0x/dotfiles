return {
  {
    "norcalli/nvim-colorizer.lua",
    -- Cargar el plugin al abrir o crear un archivo para no retrasar el inicio de Neovim
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("colorizer").setup({
        "*", -- El asterisco indica que se habilitará para todos los tipos de archivo
      }, {
        RGB = true, -- Códigos hex #RGB
        RRGGBB = true, -- Códigos hex #RRGGBB
        names = true, -- Nombres de colores como "Blue" o "blue"
        RRGGBBAA = true, -- Códigos hex con transparencia #RRGGBBAA
        rgb_fn = true, -- Funciones CSS rgb() y rgba()
        hsl_fn = true, -- Funciones CSS hsl() y hsla()
        css = true, -- Habilita todas las características de CSS
        css_fn = true, -- Habilita todas las funciones de CSS
        mode = "background", -- Modos disponibles: 'foreground', 'background', 'virtualtext'
      })
    end,
  },
}
