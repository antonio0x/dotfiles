-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Key-sequence timeout. This drives how fast the which-key popup appears.
-- It used to be set in init.lua *after* require("config.lazy"), which silently
-- overrode the 300ms which-key asks for and made the popup feel like it hung.
vim.opt.timeout = true
vim.opt.timeoutlen = 300
vim.opt.ttimeoutlen = 0

-- Spell checking
vim.opt.spell = true
vim.opt.spelllang = { "en" }

-- Use the system clipboard for all operations
vim.opt.clipboard = "unnamedplus"

-- Fix copy and paste under WSL (Windows Subsystem for Linux)
if vim.fn.has("wsl") == 1 then
  vim.g.clipboard = {
    name = "win32yank",
    copy = {
      ["+"] = "win32yank.exe -i --crlf",
      ["*"] = "win32yank.exe -i --crlf",
    },
    paste = {
      ["+"] = "win32yank.exe -o --lf",
      ["*"] = "win32yank.exe -o --lf",
    },
    cache_enabled = false,
  }
end
