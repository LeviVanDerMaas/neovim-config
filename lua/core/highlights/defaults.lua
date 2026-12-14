return {
  -- STATUSLINE
  StatusLineModeNormal = { bold = true },
  StatusLineModeVisual = { bold = true },
  StatusLineModeSelect = { bold = true },
  StatusLineModeInsert = { bold = true },
  StatusLineModeReplace = { bold = true },
  StatusLineModeCommand = { bold = true },
  StatusLineModeTerminal = { bold = true },

  StatusLineBufModified = { link = "DiagnosticError", italic = false },
  StatusLineBufModifiedNC = { link = "DiagnosticError", italic = false, dim = true },
  StatusLineOtherBufModified = { link = "DiagnosticWarn", italic = false },
  StatusLineOtherBufModifiedNC = { link = "DiagnosticWarn", italic = false, dim = true },

  StatusLineDiagnosticSignErrorNC = { link = "DiagnosticSignError", dim = true },
  StatusLineDiagnosticSignWarnNC = { link = "DiagnosticSignWarn", dim = true },
  StatusLineDiagnosticSignInfoNC = { link = "DiagnosticSignInfo", dim = true },
  StatusLineDiagnosticSignHintNC = { link = "DiagnosticSignHint", dim = true },

  -- TREESITTER
  -- bash
  ["@variable.parameter.bash"] = { link = "Normal" },
  ["@variable.bash"] = { link = "Identifier" }
}
