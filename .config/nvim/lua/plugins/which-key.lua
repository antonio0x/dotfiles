-- This file contains the configuration for the which-key.nvim plugin in Neovim.

return {
  -- Plugin: which-key.nvim
  -- URL: https://github.com/folke/which-key.nvim
  -- Description: A Neovim plugin that displays a popup with possible keybindings of the command you started typing.
  "folke/which-key.nvim",

  event = "VeryLazy", -- Load this plugin on the 'VeryLazy' event

  init = function()
    -- Set the timeout for key sequences
    vim.o.timeout = true
    vim.o.timeoutlen = 300 -- Set the timeout length to 300 milliseconds
  end,

  opts = {
    preset = "classic",
    win = { border = "single" },
  },

  keys = {
    {
      -- Keybinding to show which-key popup
      "<leader>?",
      function()
        require("which-key").show({ global = false }) -- Show the which-key popup for local keybindings
      end,
    },
    -- Grupos personalizados (LazyVim ya declara b, c, d, f, g, q, s, u, x, <tab>, w)
    { "<leader>a", group = "ai", desc = "OpenCode / AI" },
    { "<leader>T", group = "tasks", desc = "Overseer / Tasks" },
    { "<leader>I", group = "rest", desc = "REST Client (Kulala)" },
    { "<leader>o", group = "obsidian", desc = "Obsidian notes" },
    { "<leader>L", group = "LaTeX", desc = "LaTeX / VimTeX" },
  },
}
