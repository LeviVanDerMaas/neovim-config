return function()
  local format = vim.bo.fileformat
  if format ~= "unix" then
    return "[" .. format:upper() .. "]"
  else
    return ""
  end
end
