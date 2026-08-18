return {
  {
    "tpope/vim-dadbod",
    dependencies = {
      "kristijanhusak/vim-dadbod-ui",
      "kristijanhusak/vim-dadbod-completion",
    },
    cmd = {
      "DBUIToggle",
      "DBUI",
      "DBUIAddConnection",
      "DBUIFindBuffer",
    },
    init = function()
      -- Configuración de variables globales antes de que cargue el plugin
      vim.g.db_ui_save_location = vim.fn.stdpath("config") .. "/db_ui"
      vim.g.db_ui_show_database_icon = 1
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_winwidth = 35

      -- Deshabilitar mapeos por defecto molestos si lo prefieres
      vim.g.db_ui_execute_on_save = 0
    end,
    -- NOTE: <leader>D is already mapped to DBUIToggle by lazyvim.plugins.extras.lang.sql
    -- keys = { ... }
  },
}
