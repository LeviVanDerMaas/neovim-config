return {
  StatusLineModeNormal = { fg = "NvimLightBlue", ctermfg = "blue", bold = true },
  StatusLineModeVisual = { fg = "NvimLightMagenta", ctermfg = "Magenta", bold = true },
  StatusLineModeSelect = { fg = "NvimLightMagenta", ctermfg = "Magenta", bold = true },
  StatusLineModeInsert = { fg = "NvimLightGreen", ctermfg = "Green", bold = true },
  StatusLineModeReplace = { fg = "NvimLightRed", ctermfg = "Red", bold = true },
  StatusLineModeCommand = { fg = "NvimLightYellow", ctermfg = "Yellow", bold = true },
  StatusLineModeTerminal = { fg = "NvimLightCyan", ctermfg = "Cyan", bold = true },

  StatusLineBufModified = { link = "DiagnosticError" },
  StatusLineOtherBufModified = { link = "DiagnosticWarn" },

  StatusLineGitSigns = nil,
}
