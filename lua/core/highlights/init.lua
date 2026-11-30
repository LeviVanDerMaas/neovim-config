local defaults = {
  StatusLineModeNormal = { bold = true },
  StatusLineModeVisual = { bold = true },
  StatusLineModeSelect = { bold = true },
  StatusLineModeInsert = { bold = true },
  StatusLineModeReplace = { bold = true },
  StatusLineModeCommand = { bold = true },
  StatusLineModeTerminal = { bold = true },

  StatusLineBufModified = { link = "DiagnosticError" },
  StatusLineOtherBufModified = { link = "DiagnosticWarn" },
}

local function set_highlights(colorscheme)
  colorscheme = colorscheme or ""

  local has_mappings, co_highlights =
    pcall(require, "core.highlights.colorschemes." .. colorscheme)
  if type(co_highlights) == "function" then
    co_highlights = co_highlights()
  end

  local hls = defaults
  if has_mappings then
    hls = vim.tbl_extend("keep", co_highlights, defaults)
  end

  local set_hl = vim.api.nvim_set_hl
  for h, c in pairs(hls) do
    set_hl(0, h, c)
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
