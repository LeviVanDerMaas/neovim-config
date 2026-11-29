local buftype_strings = {
  acwrite = "[BufWriteCmds]",
  help = "[Help]",
  nofile = "[NoFile]",
  nowrite = "[NoWrite]",
  terminal = "[Terminal]",
  prompt = "[Prompt]",
  quickfix = "%q",
  [""] = ""
}

return function()
  local buftype = buftype_strings[vim.bo.buftype]

  if vim.wo.previewwindow then
    return "[Preview] " .. (buftype ~= "" and " " or "") .. buftype
  else
    return buftype_strings[vim.bo.buftype]
  end
end
