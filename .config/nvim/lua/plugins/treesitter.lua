-- Parsers for the file types this environment actually edits.
-- `xml` matters more than it looks: pom.xml is a daily-driver file on a Quarkus
-- project, and without a parser it gets no highlighting, folding or textobjects.
return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = {
      "xml",
      "sql",
      "dockerfile",
      "properties",
      "http",
      "java",
      "yaml",
      "json",
    },
  },
}
