return function (flavour)
  -- This is how catppuccin-nvim's detection does it too:
  flavour = flavour or require("catppuccin").flavour or vim.g.catppuccin_flavour or "mocha"

  local c = require("catppuccin.palettes").get_palette(flavour)
  local hl_Normal = vim.api.nvim_get_hl(0, { name = "Normal" })
  return {
    -- Statusline Highlights
    StatusLineModeNormal = { fg = c.blue },
    StatusLineModeVisual = { fg = c.mauve },
    StatusLineModeSelect = { fg = c.pink },
    StatusLineModeInsert = { fg = c.green },
    StatusLineModeReplace = { fg = c.maroon },
    StatusLineModeCommand = { fg = c.peach },
    StatusLineModeTerminal = { fg = c.sky },
    StatusLineBufModified = { fg = c.red },
    StatusLineOtherBufModified = { fg = c.yellow },
    StatusLineGitSigns = { fg = c.lavender },

    -- Telescope integration overrides: by default Telescope sets its floating
    -- window background to match Normal so that it looks cleaner (with a border),
    -- but Catppuccin uses NormalFloat instead which is darker. This fixes that.
    TelescopeNormal = { bg = hl_Normal.bg },
    TelescopeBorder = { bg = hl_Normal.bg },
    TelescopeTitle = { bg = hl_Normal.bg },
  }
end
