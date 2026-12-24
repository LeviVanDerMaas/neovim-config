-- NOTE: These are highlights set for the theme named "default" (neovim's
-- builtin default colorscheme), NOT the default values for these highlights.
return {
  -- Statusline Highlights
  StatusLineModeNormal = { fg = "NvimLightBlue", ctermfg = "blue" },
  StatusLineModeVisual = { fg = "NvimLightMagenta", ctermfg = "Magenta" },
  StatusLineModeSelect = { fg = "NvimLightMagenta", ctermfg = "Magenta" },
  StatusLineModeInsert = { fg = "NvimLightGreen", ctermfg = "Green" },
  StatusLineModeReplace = { fg = "NvimLightRed", ctermfg = "Red" },
  StatusLineModeCommand = { fg = "NvimLightYellow", ctermfg = "Yellow" },
  StatusLineModeTerminal = { fg = "NvimLightCyan", ctermfg = "Cyan" },
  StatusLineBufModified = { link = "DiagnosticError" },
  StatusLineOtherBufModified = { link = "DiagnosticWarn" },
  StatusLineGitSigns = nil,
}
