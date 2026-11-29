return function()
  if vim.o.laststatus == 3 and not is_winbar then
    return  vim.o.columns
  else
    return vim.api.nvim_win_get_width(0)
  end
end
