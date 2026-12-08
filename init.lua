vim.loader.enable() -- Enables module caching between sessions, including (ft)plugin/

require "core.util.saferequire" {
  -- CORE
  "core.options",
  "core.keymaps",
  "core.commands",
  "core.statusline",
  "core.diagnostics",
  "core.folds",
  "core.highlights",

  -- TREESITTER
  "plugins.treesitter",

  -- LSP
  "plugins.lsp",
  "plugins.tiny-inline-diagnostic",
  "plugins.blink-cmp",
  "plugins.fidget",

  -- QUALITY OF LIFE
  "plugins.guess-indent",
  "plugins.specs",
  "plugins.which-key",
  "plugins.nvim-surround",
  "plugins.indent-blankline",
  "plugins.mini-files",
  "plugins.neotree",

  -- TELESCOPE
  "plugins.telescope",

  -- GIT INTEGRATION
  "plugins.gitsigns",

  -- LATEX INTEGRATION,
  "plugins.vimtex",

  -- COLORSCHEME (prefer loading this late)
  "plugins.catppuccin"
}
