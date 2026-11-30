local helpers = require "core.statusline.helpers"

local function count_bufs_modified()
  local count = 0
  for _, b in pairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_get_option_value("modified", { buf = b }) then
      count = count + 1
    end
  end
  return count
end

return function()
  local bmodified = vim.bo.modified
  local num_modified = count_bufs_modified()

  if num_modified <= 0 then
    return ""
  end

  local active = helpers.current_window_is_active()
  local highlight
  if active then
    highlight = bmodified and "%#StatusLineBufModified#" or "%#StatusLineOtherBufModified#"
  else
    highlight = bmodified and "%#StatusLineBufModifiedNC#" or "%#StatusLineOtherBufModifiedNC#"
  end

  if active then
    return table.concat {
      highlight,
      "[",
      ((not bmodified or num_modified > 1) and num_modified or ""),
      (bmodified and "+" or ""),
      "]%##"
    }
  elseif bmodified then
    return highlight .. "[+]%##"
  else
    return ""
  end
end
