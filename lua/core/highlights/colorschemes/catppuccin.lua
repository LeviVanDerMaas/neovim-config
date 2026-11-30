return function (flavour)
  -- This is how catppuccin-nvim's detection does it too:
  flavour = flavour or require("catppuccin").flavour or vim.g.catppuccin_flavour or "mocha"

  local c = require("catppuccin.palettes").get_palette(flavour)
  return {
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
  }
end
