-- THIS RELIES ON THE GITSIGNS PLUGIN TO WORK

local helpers = require("core.statusline.helpers")

-- Gitsigns does not redraw the statusline after an update, so without this the
-- new data would only show up after something else triggers a redraw.
vim.api.nvim_create_autocmd("User", {
  group = vim.api.nvim_create_augroup("core.statusline.gitsigns", {}),
  pattern = "GitSignsUpdate",
  command = "redrawstatus!",
})

return function()
  local status = vim.b.gitsigns_status_dict
  local head = vim.b.gitsigns_head
  local min_diff_width = helpers.clamp_width_percent_to_columns(0.05)
  if not (status or head) or min_diff_width < 6 then
    return ""
  end
  -- Gitsigns may have set only one of the two.
  status = status or {}
  head = head or ""

  -- Do not update state while in insert or replace mode
  if not helpers.in_insert_or_replace_mode() then
    vim.b.statusline_gitsigns_status_cache = {
      added = status.added or 0,
      changed = status.changed or 0,
      removed = status.removed or 0,
    }
  end
  local s_cache = vim.b.statusline_gitsigns_status_cache or { added = 0, changed = 0, removed = 0 }
  local added = s_cache.added
  local changed = s_cache.changed
  local removed = s_cache.removed

  local diff_str = "%-" .. min_diff_width .. "("
  if (added + changed + removed) > 0 then
    local diff = {}
    if added > 0 then table.insert(diff, "+" .. added) end
    if changed > 0 then table.insert(diff, "~" .. changed) end
    if removed > 0 then table.insert(diff, "-" .. removed) end
    diff_str = table.concat { diff_str, "(", table.concat(diff, ","), ")" }
  end
  diff_str = diff_str .. "%)"

  return table.concat { "%#StatusLineGitSigns# ", head, diff_str, "%##" }
end
