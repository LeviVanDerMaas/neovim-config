return function()
  local buftype = vim.bo.buftype

  if buftype == "quickfix" then
    local isLocList = vim.fn.getwininfo(vim.fn.win_getid())[1].loclist == 1
    if isLocList then
      return vim.fn.getloclist(0, { title = true }).title
    else
      return vim.fn.getqflist({ title = true }).title
    end
  elseif buftype == "terminal" then
    return vim.b.term_title
  end

  return "%f"
end
