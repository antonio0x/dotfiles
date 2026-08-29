-- Treat Quarkus application.properties as a properties buffer with treesitter.
--
-- The Debian version of this file attached the autocmd through a
-- `config = function() ... end` on the nvim-treesitter spec. `config` is
-- replaced, not merged, so that spec silently discarded LazyVim's own
-- nvim-treesitter setup. The autocmd lives in `init` here, and `opts` only
-- adds the parser, which lazy.nvim does merge.
return {
  "nvim-treesitter/nvim-treesitter",
  optional = true,
  opts = { ensure_installed = { "properties" } },
  init = function()
    vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
      pattern = "application.properties",
      callback = function()
        vim.bo.filetype = "properties"
        pcall(vim.treesitter.start, 0, "properties")
      end,
    })
  end,
}
