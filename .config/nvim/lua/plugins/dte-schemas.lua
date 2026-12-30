-- Live JSON Schema validation for El Salvador DTE documents (Ministerio de
-- Hacienda). The schemas ship inside the project under
-- src/main/resources/schemas/, so they are discovered at startup relative to the
-- project root instead of being hardcoded to one machine or one checkout.
--
-- Effect: opening a DTE payload validates every field against the official MH
-- schema as you type, with completion for property names and enum values.

-- Document type -> schema file, as published by the MH. The trailing comment is
-- the code carried in identificacion.tipoDte.
local DTE_SCHEMAS = {
  { schema = "v2/fe-f-v2.json", patterns = { "factura", "fe-f", "dte-01" } }, -- 01 Factura
  { schema = "v4/fe-ccf-v4.json", patterns = { "ccf", "credito-fiscal", "dte-03" } }, -- 03 Comprobante de Crédito Fiscal
  { schema = "v4/fe-nr-v4.json", patterns = { "nota-remision", "dte-04" } }, -- 04 Nota de Remisión
  { schema = "v4/fe-nc-v4.json", patterns = { "nota-credito", "dte-05" } }, -- 05 Nota de Crédito
  { schema = "v4/fe-nd-v4.json", patterns = { "nota-debito", "dte-06" } }, -- 06 Nota de Débito
  { schema = "v2/fe-cr-v2.json", patterns = { "retencion", "dte-07" } }, -- 07 Comprobante de Retención
  { schema = "v2/fe-cl-v2.json", patterns = { "liquidacion", "dte-08" } }, -- 08 Comprobante de Liquidación
  { schema = "v2/fe-dcl-v2.json", patterns = { "contable-liquidacion", "dte-09" } }, -- 09 Documento Contable de Liquidación
  { schema = "v3/fe-fex-v3.json", patterns = { "exportacion", "dte-11" } }, -- 11 Factura de Exportación
  { schema = "v2/fe-fse-v2.json", patterns = { "sujeto-excluido", "dte-14" } }, -- 14 Sujeto Excluido
  { schema = "v2/fe-cd-v2.json", patterns = { "donacion", "dte-15" } }, -- 15 Comprobante de Donación
  -- Events, which carry no tipoDte of their own
  { schema = "v3/invalidacion-schema-v3.json", patterns = { "evento-invalidacion", "invalidacion" } },
  { schema = "v4/contingencia-schema-v4.json", patterns = { "evento-contingencia", "contingencia" } },
  { schema = "v1/fe-eop-v1.json", patterns = { "evento-operaciones-especiales" } },
  { schema = "v1/fe-eret-v1.json", patterns = { "evento-retorno" } },
}

---Locate the DTE schema directory for the current project, if there is one.
---@return string|nil
local function schema_dir()
  local root = vim.fs.root(vim.uv.cwd() or ".", { "pom.xml", "build.gradle", ".git" })
  if not root then
    return nil
  end
  local dir = root .. "/src/main/resources/schemas"
  if vim.fn.isdirectory(dir) == 1 then
    return dir
  end
  return nil
end

---Build jsonls `schemas` entries for whichever schema files actually exist.
---@return table[]
local function dte_schema_entries()
  local dir = schema_dir()
  if not dir then
    return {}
  end

  local entries = {}
  for _, item in ipairs(DTE_SCHEMAS) do
    local path = dir .. "/" .. item.schema
    if vim.fn.filereadable(path) == 1 then
      local file_match = {}
      for _, pattern in ipairs(item.patterns) do
        -- Cover the test fixtures and any working payload directory.
        table.insert(file_match, "**/fixtures/" .. pattern .. "*.json")
        table.insert(file_match, "**/dte/" .. pattern .. "*.json")
        table.insert(file_match, "**/payloads/" .. pattern .. "*.json")
      end
      table.insert(entries, {
        name = item.schema,
        fileMatch = file_match,
        url = "file://" .. path,
      })
    end
  end
  return entries
end

return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    -- Registered unconditionally, so the mapping is inspectable even when the
    -- current project has no schemas.
    vim.api.nvim_create_user_command("DteSchemas", function()
      local dir = schema_dir()
      if not dir then
        vim.notify("No DTE schema directory found for this project", vim.log.levels.WARN, { title = "DTE" })
        return
      end
      local lines = { "DTE schemas: " .. dir, "" }
      for _, entry in ipairs(dte_schema_entries()) do
        table.insert(lines, ("  %-34s -> %s"):format(entry.name, entry.fileMatch[1]))
      end
      vim.notify(table.concat(lines, "\n"), vim.log.levels.INFO, { title = "DTE" })
    end, { desc = "Show the DTE JSON schema mapping in effect" })

    local entries = dte_schema_entries()
    if #entries == 0 then
      return opts
    end

    opts.servers = opts.servers or {}
    opts.servers.jsonls = opts.servers.jsonls or {}
    local jsonls = opts.servers.jsonls
    jsonls.settings = jsonls.settings or {}
    jsonls.settings.json = jsonls.settings.json or {}

    local json = jsonls.settings.json
    json.validate = { enable = true }
    -- LazyVim's lang.json extra appends SchemaStore in a before_init hook, so
    -- append here instead of assigning; the specific DTE fileMatch patterns win
    -- over the generic store entries.
    json.schemas = vim.list_extend(vim.deepcopy(json.schemas or {}), entries)

    return opts
  end,
}
