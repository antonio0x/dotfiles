-- Docker / container actions under the "<leader>k" group.
--
-- Why a dedicated prefix instead of reusing "<leader>co": the LazyVim Java extra
-- registers "<leader>co" as a *buffer-local* "Organize Imports" on every .java
-- buffer, which shadows the global LazyDocker mapping exactly where containers
-- matter most. "<leader>co" is left untouched; "<leader>kd" is the reliable path.
--
-- The group label is declared in lua/plugins/which-key.lua.

---Open a command in a floating terminal rooted at the project.
---@param cmd string[]
---@return function
local function term(cmd)
  return function()
    LazyVim.terminal.open(cmd, { cwd = LazyVim.root(), border = "rounded" })
  end
end

---Find running PostgreSQL containers by inspecting their image name.
---@return { name: string, image: string }[]
local function postgres_containers()
  local out = vim.fn.systemlist({ "docker", "ps", "--format", "{{.Names}}\t{{.Image}}" })
  if vim.v.shell_error ~= 0 then
    return {}
  end

  local found = {}
  for _, line in ipairs(out) do
    local name, image = line:match("^(.-)\t(.*)$")
    if name and image and image:lower():find("postgres", 1, true) then
      table.insert(found, { name = name, image = image })
    end
  end
  return found
end

---Open a psql shell inside a running PostgreSQL container, reading the
---credentials from the container's own environment so nothing is hardcoded.
---@param container string
local function open_psql(container)
  local env = vim.fn.systemlist({ "docker", "exec", container, "printenv", "POSTGRES_USER", "POSTGRES_DB" })
  local user, db = env[1], env[2]
  if vim.v.shell_error ~= 0 or not user or not db then
    vim.notify(
      ("Could not read POSTGRES_USER/POSTGRES_DB from %s"):format(container),
      vim.log.levels.ERROR,
      { title = "Docker" }
    )
    return
  end
  term({ "docker", "exec", "-it", container, "psql", "-U", user, "-d", db })()
end

---Entry point for the psql keymap: pick a container when there is more than one.
local function psql_shell()
  if vim.fn.executable("docker") == 0 then
    vim.notify("docker is not on PATH", vim.log.levels.ERROR, { title = "Docker" })
    return
  end

  local containers = postgres_containers()
  if #containers == 0 then
    vim.notify("No running PostgreSQL container found", vim.log.levels.WARN, { title = "Docker" })
    return
  end
  if #containers == 1 then
    open_psql(containers[1].name)
    return
  end

  vim.ui.select(containers, {
    prompt = "PostgreSQL container:",
    format_item = function(item)
      return ("%s  (%s)"):format(item.name, item.image)
    end,
  }, function(choice)
    if choice then
      open_psql(choice.name)
    end
  end)
end

return {
  "folke/snacks.nvim",
  optional = true,
  keys = {
    { "<leader>kd", term({ "lazydocker" }), desc = "LazyDocker" },
    { "<leader>ku", term({ "docker", "compose", "up", "-d" }), desc = "Compose up (detached)" },
    { "<leader>kk", term({ "docker", "compose", "down" }), desc = "Compose down" },
    { "<leader>kl", term({ "docker", "compose", "logs", "-f" }), desc = "Compose logs (follow)" },
    { "<leader>kp", term({ "docker", "compose", "ps" }), desc = "Compose ps" },
    { "<leader>ks", psql_shell, desc = "psql shell in container" },
  },
}
