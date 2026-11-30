local helpers = require("core.statusline.helpers")

return function()
  -- Do not update state while in insert mode
  -- We do update in Replace mode to stay consistent with update_in_insert behaviour
  if not helpers.in_insert_or_replace_mode() then
    vim.b.statusline_diagnostics_cache = vim.diagnostic.status()
  end

  return vim.b.statusline_diagnostics_cache or ""
end
