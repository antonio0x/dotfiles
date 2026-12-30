-- vim-dadbod + dadbod-ui.
--
-- The connection is derived from the project's own compose file at startup
-- rather than hardcoded, so no credentials live in this config and the setup
-- follows whatever project is open. Set DATABASE_URL to override.

---Find the compose file for a project root.
---@param root string
---@return string|nil
local function compose_file(root)
  for _, name in ipairs({ "docker-compose.yml", "docker-compose.yaml", "compose.yml", "compose.yaml" }) do
    local path = root .. "/" .. name
    if vim.fn.filereadable(path) == 1 then
      return path
    end
  end
  return nil
end

---Extract a PostgreSQL DSN from a compose file.
---Scans the whole file for the standard postgres image env vars and the host
---port published against 5432. Assumes a single postgres service, which is the
---usual shape for a project-local development database.
---@param path string
---@return string|nil
local function postgres_dsn(path)
  local ok, lines = pcall(vim.fn.readfile, path)
  if not ok then
    return nil
  end

  local user, pass, db, port
  for _, line in ipairs(lines) do
    user = user or line:match("POSTGRES_USER:%s*[\"']?([^\"'%s]+)")
    pass = pass or line:match("POSTGRES_PASSWORD:%s*[\"']?([^\"'%s]+)")
    db = db or line:match("POSTGRES_DB:%s*[\"']?([^\"'%s]+)")
    port = port or line:match("[\"']?(%d+):5432[\"']?")
  end

  if not (user and db) then
    return nil
  end
  -- The scheme must be "postgresql", not "postgres": vim-dadbod resolves its
  -- adapter from the URL scheme and the adapter file is adapter/postgresql.vim,
  -- so "postgres://" fails with "no adapter for postgres".
  return ("postgresql://%s:%s@localhost:%s/%s"):format(user, pass or "", port or "5432", db)
end

---Build vim.g.dbs for the current project.
local function project_dbs()
  if vim.env.DATABASE_URL and vim.env.DATABASE_URL ~= "" then
    return { { name = "env:DATABASE_URL", url = vim.env.DATABASE_URL } }
  end

  local root = vim.fs.root(vim.uv.cwd() or ".", { "pom.xml", "build.gradle", "package.json", ".git" })
  if not root then
    return {}
  end

  local compose = compose_file(root)
  if not compose then
    return {}
  end

  local dsn = postgres_dsn(compose)
  if not dsn then
    return {}
  end

  return { { name = vim.fs.basename(root), url = dsn } }
end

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
      vim.g.db_ui_save_location = vim.fn.stdpath("config") .. "/db_ui"
      vim.g.db_ui_show_database_icon = 1
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_winwidth = 35
      vim.g.db_ui_execute_on_save = 0

      vim.g.dbs = project_dbs()
    end,
    -- NOTE: <leader>D is already mapped to DBUIToggle by the LazyVim sql extra.
  },
}
