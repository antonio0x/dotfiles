-- Single source of truth for user-defined which-key groups.
--
-- which-key v3 reads group labels from `opts.spec` on the which-key plugin spec
-- itself. Declaring `group = "..."` inside a plugin's lazy.nvim `keys = {}` table
-- does NOT work: that table is lazy.nvim's keymap-loading trigger, and which-key
-- never receives the group from it. That was the bug behind the "+N keymaps"
-- labels. `opts_extend = { "spec" }` lets LazyVim's own groups and any other
-- spec append here instead of overwriting.
return {
  -- Plugin: which-key.nvim
  -- URL: https://github.com/folke/which-key.nvim
  -- Description: Displays a popup with the keybindings available from the keys typed so far.
  "folke/which-key.nvim",

  event = "VeryLazy",

  opts_extend = { "spec" },

  opts = {
    preset = "classic",
    win = { border = "single" },

    spec = {
      {
        mode = { "n", "v" },

        -- Groups that previously rendered as "+N keymaps"
        { "<leader>m", group = "marks", icon = "" },
        { "<leader>o", group = "notes/obsidian", icon = "" },
        { "<leader>I", group = "rest/http", icon = "" },
        { "<leader>T", group = "tasks/build", icon = "" },

        -- Groups added for the DTE workflow
        { "<leader>j", group = "java/quarkus", icon = "" },
        { "<leader>k", group = "docker", icon = "" },

        -- Standalone keys that had no readable description
        { "<leader>og", desc = "Gemini CLI" },
        { "<leader>D", desc = "Database UI (dadbod)" },
      },
    },
  },

  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer keymaps",
    },
  },
}
