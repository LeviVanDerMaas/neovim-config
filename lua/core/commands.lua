local cmd = vim.api.nvim_create_user_command



-- Don't bother with a custom incsearch implementation via command-preview.
local function search(data)
  vim.fn.setreg("/", data.args, "c")
  vim.o.hlsearch = true
end
cmd("Search", search, { nargs = 1 })
cmd("Hl", search, { nargs = 1 })
