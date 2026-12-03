return function()
  local fenc = vim.bo.fenc
  if fenc ~= "" and fenc ~= "utf-8" then
    return "[" .. fenc:upper() .. "]"
  else
    return ""
  end
end
