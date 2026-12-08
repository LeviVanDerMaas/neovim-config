vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      format = {
        enable = true,
        defaultConfig = {
          space_before_closure_open_parenthesis = "false"
        }
      }
    }
  }
})
