-- jk / kj as escape, without the typing delay.
--
-- Mapping "jk" directly makes Neovim hold every literal `j` for timeoutlen
-- while it waits to see whether a `k` follows, so the character appears late
-- in every buffer and in every fuzzy-finder prompt. This plugin instead
-- measures the gap between the two keystrokes and never blocks the first one.
return {
  "max397574/better-escape.nvim",
  event = "VeryLazy",
  opts = {
    -- Max gap between the two keys. The default is timeoutlen (1000ms), which
    -- is long enough that an ordinary "j" then "k" while typing prose escapes
    -- by accident.
    timeout = 200,
    -- Only the sequences configured below; the plugin's defaults also bind jj.
    default_mappings = false,
    mappings = {
      i = {
        j = { k = "<Esc>" },
        k = { j = "<Esc>" },
      },
      c = {
        j = { k = "<C-c>" },
        k = { j = "<C-c>" },
      },
      t = {
        j = { k = "<C-\\><C-n>" },
        k = { j = "<C-\\><C-n>" },
      },
      v = {
        j = { k = "<Esc>" },
        k = { j = "<Esc>" },
      },
    },
  },
}
