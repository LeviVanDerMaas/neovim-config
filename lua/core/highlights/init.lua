local defaults = {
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
  StatusLineDiagnosticSignHintNC = { link = "DiagnosticSignHint", dim = true }
}

local nvim_set_hl = vim.api.nvim_set_hl
local function set_hl(h, c)
  if c.link then
    -- First we set the link, then we remove it and set all other values
    -- so that they merge with the values of the linked hl group
    c = vim.tbl_extend("keep", c, {})
    nvim_set_hl(0, h, c)
    c.link = nil
  end
  nvim_set_hl(0, h, c)
end

local function set_highlights(colorscheme)
  colorscheme = colorscheme or ""

  local has_mappings, co_highlights =
    pcall(require, "core.highlights.colorschemes." .. colorscheme)
  if type(co_highlights) == "function" then
    co_highlights = co_highlights()
  end

  -- First ensure defaults are properly set
  for h, c in pairs(defaults) do
    set_hl(h, c)
  end

  -- Now set custom highlights using "update" to merge with defaults
  local hls = defaults
  if has_mappings then
    hls = vim.tbl_extend("keep", co_highlights, defaults)
  end
  for h, c in pairs(hls) do
    local cu = vim.tbl_extend("force", c, { update = true })
    set_hl(h, cu)
  end
end

local augroup = vim.api.nvim_create_augroup("core.highlights", { clear = false })
vim.api.nvim_create_autocmd("ColorScheme", {
  desc = "Setup highlights from custom config.",
  group = augroup,
  callback = function(ev)
    set_highlights(ev.match)
  end
})
vim.api.nvim_create_autocmd("VimEnter", {
  desc = "Setup highlights from custom config.",
  once = true,
  group = augroup,
  callback = function()
    if vim.g.colors_name == "default" then
      set_highlights("default")
    end
  end
})
