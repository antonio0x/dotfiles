return {
  {
    "stevearc/overseer.nvim",
    cmd = {
      "OverseerOpen",
      "OverseerClose",
      "OverseerToggle",
      "OverseerRun",
      "OverseerBuild",
      "OverseerQuickAction",
      "OverseerTaskAction",
      "OverseerClearCache",
    },
    keys = {
      { "<leader>To", "<cmd>OverseerToggle<cr>", desc = "Toggle task list" },
      { "<leader>Tr", "<cmd>OverseerRun<cr>", desc = "Run a task" },
      { "<leader>Tq", function() require("overseer").run_template({ name = "Quarkus Dev" }) end, desc = "Run Quarkus Dev" },
      { "<leader>Ta", "<cmd>OverseerQuickAction<cr>", desc = "Quick action on task" },
      { "<leader>Ti", "<cmd>OverseerInfo<cr>", desc = "Overseer task info" },
    },
    opts = {
      strategy = "terminal",
      templates = { "builtin" },
      component_aliases = {
        default = {
          { "display_duration", detail_level = 2 },
          "on_output_summarize",
          "on_exit_set_status",
          "on_complete_notify",
          "on_complete_dispose",
        },
      },
    },
    init = function()
      -- Quarkus/Maven/Docker templates — solo aparecen si el proyecto tiene pom.xml o compose
      local overseer = require("overseer")

      overseer.register_template({
        name = "Quarkus Dev",
        builder = function()
          return {
            cmd = "./mvnw",
            args = { "quarkus:dev" },
            name = "Quarkus Dev Mode",
          }
        end,
        condition = {
          callback = function()
            return vim.fn.filereadable("pom.xml") == 1
          end,
        },
      })

      overseer.register_template({
        name = "Maven Test",
        builder = function()
          return {
            cmd = "./mvnw",
            args = { "test" },
            name = "Maven Test",
          }
        end,
        condition = {
          callback = function()
            return vim.fn.filereadable("pom.xml") == 1
          end,
        },
      })

      overseer.register_template({
        name = "Maven Package",
        builder = function()
          return {
            cmd = "./mvnw",
            args = { "package", "-DskipTests" },
            name = "Maven Package",
          }
        end,
        condition = {
          callback = function()
            return vim.fn.filereadable("pom.xml") == 1
          end,
        },
      })

      overseer.register_template({
        name = "Maven Native Build",
        builder = function()
          return {
            cmd = "./mvnw",
            args = { "package", "-Dnative", "-DskipTests" },
            name = "GraalVM Native Image",
          }
        end,
        condition = {
          callback = function()
            return vim.fn.filereadable("pom.xml") == 1
          end,
        },
      })

      overseer.register_template({
        name = "Docker Compose Up",
        builder = function()
          return {
            cmd = "docker",
            args = { "compose", "up", "-d" },
            name = "Docker Compose Up",
          }
        end,
        condition = {
          callback = function()
            return vim.fn.filereadable("docker-compose.yml") == 1 or vim.fn.filereadable("compose.yml") == 1
          end,
        },
      })

      overseer.register_template({
        name = "Docker Compose Down",
        builder = function()
          return {
            cmd = "docker",
            args = { "compose", "down" },
            name = "Docker Compose Down",
          }
        end,
        condition = {
          callback = function()
            return vim.fn.filereadable("docker-compose.yml") == 1 or vim.fn.filereadable("compose.yml") == 1
          end,
        },
      })
    end,
  },
}
