local mode = require "core.statusline.mode"
local bufsmodified = require "core.statusline.bufsmodified"
local buftype = require "core.statusline.buftype"
local filename = require "core.statusline.filename"
local fileencoding = require "core.statusline.fileencoding"
local fileformat = require "core.statusline.fileformat"
local gitsigns = require "core.statusline.gitsigns"

local function space_if(component)
  if component ~= "" then
    return component .. " "
  else
    return component
  end
end

function statusline()
  return table.concat {
    " %-8(", mode(), "%) %4(", bufsmodified(), "%) ",
    space_if(buftype()), "%<", filename(), " ", space_if(fileencoding()), fileformat(),
    "%=",
    vim.diagnostic.status(), "    ", gitsigns(), "  %4l,%-4c %9(%P/%LL%) ",
  }
end
