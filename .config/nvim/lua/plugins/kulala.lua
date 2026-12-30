return {
  {
    "mistweaverco/kulala.nvim",
    ft = { "http", "rest" },
    keys = {
      -- El grupo "<leader>I" se declara en lua/plugins/which-key.lua (opts.spec).
      -- Declararlo acá dentro de `keys` no tenía efecto: which-key nunca lo recibía.

      -- Corrección 2: Eliminar los 'ft' redundantes de cada atajo individual
      {
        "<leader>Ir",
        function()
          require("kulala").run()
        end,
        desc = "Ejecutar petición actual",
      },
      {
        "<leader>Ia",
        function()
          require("kulala").run_all()
        end,
        desc = "Ejecutar todas las peticiones",
      },
      {
        "<leader>Ii",
        function()
          require("kulala").inspect()
        end,
        desc = "Inspeccionar petición",
      },
      {
        "<leader>It",
        function()
          require("kulala").toggle_view()
        end,
        desc = "Cambiar vista (Cuerpo/Cabeceras)",
      },
      {
        "<leader>In",
        function()
          require("kulala").jump_next()
        end,
        desc = "Siguiente petición",
      },
      {
        "<leader>Ip",
        function()
          require("kulala").jump_prev()
        end,
        desc = "Petición anterior",
      },
    },
    opts = {
      display_mode = "split",
      show_next_to_key = true,
    },
  },
}
