local cmd = vim.api.nvim_create_user_command

cmd("Search", function(data)
  vim.fn.setreg("/", data.fargs, "c")
  vim.o.hlsearch = true
end, { nargs = 1 })
