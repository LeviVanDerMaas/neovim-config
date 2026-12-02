local buftype_strings = {
  acwrite = "[BufWriteCmds]",
  help = "[Help]",
  nofile = "[NoFile]",
  nowrite = "[NoWrite]",
  terminal = "[Terminal]",
  prompt = "[Prompt]",
  quickfix = "%q",
}

return function()
  local flags = {}

  local buftype = vim.bo.buftype
  if buftype ~= "" then
    table.insert(flags, buftype_strings[buftype])
  elseif not vim.bo.modifiable then
    table.insert(flags, "[-]")
  elseif vim.bo.readonly then
    table.insert(flags, "[RO]")
  end

  if vim.wo.previewwindow then table.insert(flags, "[Preview]") end

  return table.concat(flags, " ")
end
