return function (flavour)
  -- This is how catppuccin-nvim's detection does it too:
  flavour = flavour or require("catppuccin").flavour or vim.g.catppuccin_flavour or "mocha"

  local c = require("catppuccin.palettes").get_palette(flavour)
  return {
    StatusLineModeNormal = { fg = c.blue, bold = true },
    StatusLineModeVisual = { fg = c.mauve, bold = true },
    StatusLineModeSelect = { fg = c.pink, bold = true },
    StatusLineModeInsert = { fg = c.green, bold = true },
    StatusLineModeReplace = { fg = c.maroon, bold = true },
    StatusLineModeCommand = { fg = c.peach, bold = true },
    StatusLineModeTerminal = { fg = c.sky, bold = true },

    StatusLineBufModified = { fg = c.red },
    StatusLineOtherBufModified = { fg = c.yellow },

    StatusLineGitSigns = { fg = c.lavender },
  }
end
