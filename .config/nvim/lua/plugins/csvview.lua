return {
  {
    "hat0uma/csvview.nvim",
    ft = { "csv", "tsv" },
    cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle" },
    keys = {
      { "<leader>cv", "<cmd>CsvViewToggle<cr>", desc = "Toggle CSV Column View" },
    },
    opts = {
      parser = {
        async_chunk_size = 300,
        delimiter = {
          default = ",",
          ft = {
            tsv = "\t",
          },
        },
        quote_char = '"',
        comments = { "#" },
      },
      view = {
        display_mode = "border", -- Opciones: "border", "column"
      },
    },
  },
}
