-- vimtex settings on top of the LazyVim lang.tex extra.
--
-- The extra already declares the plugin (with lazy = false, which inverse
-- search needs) and owns `config`. This spec only contributes `init` and
-- `keys`, which lazy.nvim merges, so the extra's setup is left intact.
return {
  "lervag/vimtex",
  optional = true,

  -- vim.g values must exist before VimTeX starts on a buffer.
  init = function()
    vim.g.tex_flavor = "latex"
    vim.g.vimtex_view_method = "zathura"
    vim.g.vimtex_compiler_method = "latexmk"

    vim.g.vimtex_compiler_latexmk = {
      backend = "nvim",
      background = 1,
      build_dir = "",
      callback = 1,
      continuous = 1,
      executable = "latexmk",
      options = {
        "-verbose",
        "-file-line-error",
        "-synctex=1",
        "-interaction=nonstopmode",
      },
    }

    vim.g.vimtex_quickfix_mode = 0

    -- LazyVim binds <leader>L to its changelog, which would swallow the whole
    -- LaTeX group below. Release it deliberately rather than shadowing it.
    pcall(vim.keymap.del, "n", "<leader>L")
  end,

  keys = {
    { "<leader>L", "", desc = "+latex", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Lc", "<plug>(vimtex-compile)", desc = "Compile", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Lv", "<plug>(vimtex-view)", desc = "View PDF", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Li", "<plug>(vimtex-info)", desc = "Project Info", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Lt", "<plug>(vimtex-toc-open)", desc = "TOC", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Le", "<plug>(vimtex-errors)", desc = "Show Errors", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Lk", "<plug>(vimtex-stop)", desc = "Stop Compiler", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Lr", "<plug>(vimtex-reverse-search)", desc = "Reverse Search", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Ll", "<plug>(vimtex-log)", desc = "Compiler Log", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Lo", "<plug>(vimtex-compile-output)", desc = "Output", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Ls", "<plug>(vimtex-toggle-main)", desc = "Set Main File", ft = { "tex", "plaintex", "latex" } },
    { "<leader>LC", "<plug>(vimtex-clean-full)", desc = "Clean Aux Files", ft = { "tex", "plaintex", "latex" } },
    { "<leader>Lg", "<plug>(vimtex-status)", desc = "Status", ft = { "tex", "plaintex", "latex" } },
  },
}
