return {
  "jugarpeupv/aws.nvim",
  dependencies = {
    "folke/snacks.nvim",
  },
  -- Definimos las teclas aquí afuera para que LazyVim registre el atajo
  -- y cargue el plugin automáticamente en cuanto lo presiones.
  keys = {
    { "<leader>aw", "<cmd>AwsPicker<CR>", desc = "AWS Picker (Services)" },
  },
  config = function()
    require("aws").setup({
      -- Tus configuraciones personalizadas de AWS van aquí si las necesitas
    })
  end,
}
