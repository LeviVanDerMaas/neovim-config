local getLargestPrefix = require("core.util.table").getLargestPrefix

local mode_names = {
  -- Base modes (single-char).
  n = "NORMAL",
  v = "VISUAL",
  V = "V-LINE",
  ["\22"] = "V-BLOCK",
  s = "SELECT",
  S = "S-LINE",
  ["\19"] = "S-BLOCK",
  i = "INSERT",
  R = "REPLACE",
  c = "COMMAND",
  r = "PROMPT",
  ["!"] = "SHELL",
  t = "TERMINAL",

  -- Operator pending
  no = "OPENDING",

  -- Ex mode
  cv = "EX",

  -- Virtual replacement mode
  Rv = "R-VIRT",

  -- i_CTRL-O (i.e.temporary NORMAL mode)
  niI = "I-NORMAL",
  niR = "R-NORMAL",
  niV = "R-NORMAL",
  nt = "T-NORMAL",

  -- v_CTRL-O (i.e. temporary VISUAL mode)
  vs = "V-SELECT",
  Vs = "V-SELECT",
  ["\22s"] = "V-SELECT",

  -- Completion modes
  ic = "I-COMPL",
  ix = "I-XCOMPL",
  Rc = "R-COMPL",
  Rx = "R-XCOMPL",
  Rvc = "R-COMPL",
  Rvx = "R-XCOMPL",
}
setmetatable(mode_names, { __index = getLargestPrefix })

local mode_highlights = {
  n = "StatusLineModeNormal",
  v = "StatusLineModeVisual",
  V = "StatusLineModeVisual",
  ["\22"] = "StatusLineModeVisual",
  s = "StatusLineModeSelect",
  S = "StatusLineModeSelect",
  ["\19"] = "StatusLineModeSelect",
  i = "StatusLineModeInsert",
  R = "StatusLineModeReplace",
  c = "StatusLineModeCommand",
  r = "StatusLineModeCommand",
  ["!"] = "StatusLineModeCommand",
  t = "StatusLineModeTerminal",
}
setmetatable(mode_highlights, { __index = getLargestPrefix })


return function()
  local mode = vim.api.nvim_get_mode().mode
  return table.concat { "%#", mode_highlights[mode], "#", mode_names[mode], "%##" }
end
