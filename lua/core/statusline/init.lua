local helpers = require "core.statusline.helpers"
local mode = require "core.statusline.mode"
local bufsmodified = require "core.statusline.bufsmodified"
local bufflags = require "core.statusline.bufflags"
local filename = require "core.statusline.filename"
local fileencoding = require "core.statusline.fileencoding"
local fileformat = require "core.statusline.fileformat"
local diagnostics = require "core.statusline.diagnostics"
local gitsigns = require "core.statusline.gitsigns"

local function if_active(component)
  return helpers.current_window_is_active() and component() or ""
end
local function space_if(component)
  local str = component()
  if str ~= "" then
    return str .. " "
  else
    return str
  end
end

---@diagnostic disable-next-line: lowercase-global
function statusline()
  return table.concat {
    " %-8(", if_active(mode), "%) %4(", bufsmodified(), "%) ",
    space_if(bufflags), "%<", filename(), " ", space_if(fileencoding), fileformat(),
    "%=",
    diagnostics(), "    ", if_active(gitsigns), "  %4l,%-4c %9(%P/%LL%) ",
  }
end

vim.o.statusline = "%{%v:lua.statusline()%}"
