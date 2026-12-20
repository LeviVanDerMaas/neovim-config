local helpers = require "core.statusline.helpers"
local make_cacheable = require "core.util.make_cacheable"

-- The count is the same for every window, so it is cached globally. It can only
-- change when some buffer's 'modified' flag changes, or a buffer disappears.
-- Invalidating alone is not enough here: OptionSet is deferred for 'modified',
-- and BufUnload/BufWipeout fire while the buffer still exists, so in both cases
-- a redraw may already have used the stale count. Force a fresh redraw.
local count_bufs_modified, invalidate_count = make_cacheable(function()
  local count = 0
  for _, b in pairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_get_option_value("modified", { buf = b }) then
      count = count + 1
    end
  end
  return count
end, "OptionSet", { pattern = "modified" })
local function invalidate_and_redraw()
  invalidate_count()
  vim.cmd "redrawstatus!"
end
local group = vim.api.nvim_create_augroup("core.statusline.bufsmodified", {})
vim.api.nvim_create_autocmd("OptionSet", {
  group = group,
  pattern = "modified",
  callback = invalidate_and_redraw,
})
vim.api.nvim_create_autocmd({ "BufUnload", "BufWipeout" }, {
  group = group,
  callback = function() vim.schedule(invalidate_and_redraw) end,
})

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
