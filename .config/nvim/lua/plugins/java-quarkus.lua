-- Java / Quarkus project actions under the "<leader>j" group.
--
-- The group label itself is declared in lua/plugins/which-key.lua. These keys
-- hang off the overseer.nvim spec because every build action runs as an overseer
-- task, which gives a task list, exit status and notifications for free — the
-- same pattern already used by lua/plugins/overseer.lua.

---Resolve the Maven command for a project root: prefer the wrapper, fall back to
---a system `mvn`, and return nil when neither is usable.
---@param root string
---@return string|nil
local function maven_cmd(root)
  local wrapper = root .. "/mvnw"
  if vim.fn.executable(wrapper) == 1 then
    return wrapper
  end
  if vim.fn.executable("mvn") == 1 then
    return "mvn"
  end
  return nil
end

---Build a keymap callback that runs Maven with the given arguments as an
---overseer task in the project root.
---@param args string[]
---@param name string
---@return function
local function mvn_task(args, name)
  return function()
    local root = LazyVim.root()
    local cmd = maven_cmd(root)
    if not cmd then
      vim.notify("No ./mvnw wrapper and no `mvn` on PATH", vim.log.levels.ERROR, { title = "Java/Quarkus" })
      return
    end

    local ok, overseer = pcall(require, "overseer")
    if not ok then
      vim.notify("overseer.nvim is not available", vim.log.levels.ERROR, { title = "Java/Quarkus" })
      return
    end

    local task = overseer.new_task({
      name = name,
      cmd = cmd,
      args = args,
      cwd = root,
    })
    task:start()
    overseer.open({ enter = false, direction = "bottom" })
  end
end

---Prompt for a Quarkus extension and add it to the project.
local function add_extension()
  vim.ui.input({ prompt = "Quarkus extension: " }, function(input)
    if not input or input == "" then
      return
    end
    mvn_task({ "quarkus:add-extension", "-Dextensions=" .. input }, "Quarkus add-extension: " .. input)()
  end)
end

return {
  "stevearc/overseer.nvim",
  optional = true,
  keys = {
    -- Run
    { "<leader>jd", mvn_task({ "quarkus:dev" }, "Quarkus Dev"), desc = "Quarkus dev mode" },
    {
      "<leader>jD",
      mvn_task({ "quarkus:dev", "-Ddebug", "-Dsuspend" }, "Quarkus Dev (suspended)"),
      desc = "Quarkus dev mode (debug, suspended on 5005)",
    },

    -- Build & test
    { "<leader>jb", mvn_task({ "package", "-DskipTests" }, "Maven Package"), desc = "Package (skip tests)" },
    { "<leader>jt", mvn_task({ "test" }, "Maven Test"), desc = "Run Maven tests" },
    { "<leader>je", add_extension, desc = "Add Quarkus extension" },

    -- Flyway migrations
    { "<leader>jm", mvn_task({ "flyway:migrate" }, "Flyway Migrate"), desc = "Flyway migrate" },
    { "<leader>ji", mvn_task({ "flyway:info" }, "Flyway Info"), desc = "Flyway info" },

    -- Language server
    {
      "<leader>ju",
      function()
        local ok, jdtls = pcall(require, "jdtls")
        if not ok then
          vim.notify("nvim-jdtls is not loaded — open a .java file first", vim.log.levels.WARN)
          return
        end
        jdtls.update_project_config()
      end,
      desc = "jdtls: update project config",
    },
    {
      "<leader>jr",
      "<cmd>LspRestart jdtls<cr>",
      desc = "jdtls: restart language server",
    },
  },
}
