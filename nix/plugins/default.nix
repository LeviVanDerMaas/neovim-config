{ pkgs, ... }: with pkgs; with pkgs.vimPlugins; [

  # TREESITTER
  (import ./treesitter.nix nvim-treesitter)
  nvim-treesitter-textobjects # Adds syntax-based textobjects, using treesitter.

  # LSP
  {
    plugin = nvim-lspconfig; # (Semi-)official LSP configurations for nvim. Does not provide lsps itself.
    extraDeps = [
      lazydev-nvim # Configure LuaLS for editing neovim config
    ];
    extraPackages = [
      # LSPS
      lua-language-server
      clang-tools # This has the clangd lsp
      nixd
    ];
  }
  {
    plugin = blink-cmp; # Comprehensive, batteries-included, neovim completion engine
    extraDeps = [
      blink-compat # Compatibility layer for nvim-cmp sources
    ];
  }
  tiny-inline-diagnostic-nvim # Very neat inline diagnostics plugin
  fidget-nvim # Adds corner-window with LSP (and optionally for other) notifications

  # QUALITY OF LIFE
  catppuccin-nvim # Theme; integrates with many plugins
  specs-nvim # Highlights the cursor after doing jumps and swapping windows
  guess-indent-nvim # Heurstically set local expandtab, tabstop, softtabstop, shiftfwidth
  which-key-nvim # Shows popups with available key bindings on short pause
  nvim-surround # Operator-based insertion and manipulation of pairs like (), "", etc.
  rainbow-delimiters-nvim # Adds rainbow coloring to pair-based delimiters.
  indent-blankline-nvim # Adds indentation guides, integrates with rainbow-delimiters
  mini-files # File system navigator and manipulator
  {
    plugin = neo-tree-nvim; # Extensive filetree plugin for vim
    extraDeps = [
      nui-nvim # Required dep
      plenary-nvim # Required dep
      nvim-web-devicons # Optional for file icons
      # Has some other optional plugins to integrate with
    ];
  }

  # TELESCOPE
  {
    plugin = telescope-nvim;
    extraDeps = [
      plenary-nvim # Required dep
      telescope-fzf-native-nvim # Recommended for better sorting performance
      nvim-web-devicons # (Optional) nerd font icons
    ];
    extraPackages = [
      ripgrep # Recommended, and required for grep pickers
      # fd is optional dep, but seems to be only used when rg is not available.
    ];
  }

  # GIT INTEGRATION
  vim-fugitive # Git interface for Vim (repo-level)
  gitsigns-nvim # Deep buffer-level integration for Git

  # LATEX INTEGRATION
  vimtex
  cmp-vimtex # nvim-cmp source over vimtex

  # ZOXIDE INTEGRATION
  zoxide-vim
]
