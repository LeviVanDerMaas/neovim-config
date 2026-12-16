local M = {
  -- NOTE: these area read during filetype detection and will not apply if set afterward.
  -- A table of languages names, where each key-value pair describes what treesitter
  -- features to use for that language. If a table is assigned to a language,
  -- reads boolean keys `highlighting`, `indentation` and `folding` to configure
  -- usage individually. Otherwise, treated as a bool that enables all features or none.
  -- Except where intenrally set by this module, all features for all languages default to true.
  lang_features = {
    markdown = { indentation = false }
  }
}

require("nvim-treesitter-textobjects").setup {
  select = {
    lookahead = true
  }
}

-- Globally unset the following rarely used mappings as they will interfere
-- with my workflow when I hit them when treesitter has not defined them.
vim.keymap.set("n", "<C-]>", "<Nop>")
vim.keymap.del("n", "]b")

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("plugins.treesitter", { clear = false }),
  nested = true, -- Must be nested to be able to trigger any OptionSet autocmds
  callback = function (args)
    local lang = vim.treesitter.language.get_lang(args.match) or args.match
    local config = M.lang_features[lang] or {}

    -- No parser is available for this language, so there is nothing to set up.
    -- (In particular, querying textobjects below would throw an error for any
    -- language that nvim-treesitter-textobjects ships queries for.)
    if not vim.treesitter.language.add(lang) then return end

    -- Enable treesitter-based highlighting
    if config.highlighting ~= false then
      vim.treesitter.start()
    end

    -- Enable treesitter-based indentening
    if config.indentation ~= false then
      vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end

    --Enable treesitter-based folding
    if config.folding ~= false then
      vim.wo[0][0].foldmethod = 'expr'
      vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    end

    --- NVIM-TREESITTER-TEXTOBJECTS -------------------------------------------
    local supported = {}
    for _, textobject in pairs(require "nvim-treesitter-textobjects.shared".available_textobjects(lang)) do
      supported[textobject] = true
    end

    -- Create a mapping for a treesitter text object IF it is supported.
    local tso_km = function(mode, keys, kind, action, textobject, desc)
      if not supported[textobject] then return end
      local func = require("nvim-treesitter-textobjects." .. kind)[action]
      vim.keymap.set(mode, keys, function()
        func("@" .. textobject)
      end, { buffer = args.buf, desc = "TS: " .. desc})
    end

    local ts_select = function(keys, textobject, desc)
      tso_km({ "v", "o" }, keys, "select", "select_textobject", textobject, desc)
    end
    local ts_move = function(keys, action, textobject, desc)
      tso_km({ "n", "v", "o" }, keys, "move", action, textobject, desc)
    end
    local ts_swap = function(keys, action, textobject, desc)
      tso_km("n", keys, "swap", action, textobject, desc)
    end

    -- function mappings
    ts_select("if", "function.inner", "function body")
    ts_select("af", "function.outer", "function")
    ts_move("]f", "goto_next_start", "function.outer", "next function start")
    ts_move("]F", "goto_next_end", "function.outer", "next function end")
    ts_move("[f", "goto_previous_start", "function.outer", "previous function start")
    ts_move("[F", "goto_previous_end", "function.outer", "previous function end")
    ts_swap("<C-]>f", "swap_next", "function.outer", "swap next function")
    ts_swap("<C-[>f", "swap_previous", "function.outer", "swap previous function")

    -- argument (parameter) mappings
    ts_select("ia", "parameter.inner", "argument body")
    ts_select("aa", "parameter.outer", "argument")
    ts_move("]a", "goto_next_start", "parameter.outer", "next argument start")
    ts_move("]A", "goto_next_end", "parameter.outer", "next argument end")
    ts_move("[a", "goto_previous_start", "parameter.outer", "previous argument start")
    ts_move("[A", "goto_previous_end", "parameter.outer", "previous argument end")
    ts_swap("<C-]>a", "swap_next", "parameter.inner", "swap next argument")
    ts_swap("<C-[>a", "swap_previous", "parameter.inner", "swap previous argument")

    -- variable/assignment mappings
    ts_select("iv", "assignment.inner", "assignment body")
    ts_select("av", "assignment.outer", "assignment")
    ts_move("]v", "goto_next_start", "assignment.outer", "next assignment start")
    ts_move("]V", "goto_next_end", "assignment.outer", "next assignment end")
    ts_move("[v", "goto_previous_start", "assignment.outer", "previous assignment start")
    ts_move("[V", "goto_previous_end", "assignment.outer", "previous assignment end")
    ts_swap("<C-]>v", "swap_next", "assignment.outer", "swap next assignment")
    ts_swap("<C-[>v", "swap_previous", "assignment.outer", "swap previous assignment")

    -- class mappings
    ts_select("ic", "class.inner", "class body")
    ts_select("ac", "class.outer", "class")
    ts_move("]]", "goto_next_start", "class.outer", "next class start")
    ts_move("][", "goto_next_end", "class.outer", "next class end")
    ts_move("[]", "goto_previous_start", "class.outer", "previous class start")
    ts_move("[[", "goto_previous_end", "class.outer", "previous class end")
    ts_swap("<C-]>c", "swap_next", "class.outer", "swap next class")
    ts_swap("<C-[>c", "swap_previous", "class.outer", "swap previous class")

    -- statement mappings
    ts_select("iS", "statement.outer", "statement")
    ts_select("aS", "statement.outer", "statement")
    ts_move("]S", "goto_next_start", "statement.outer", "next statement start")
    ts_move("[S", "goto_previous_start", "statement.outer", "previous statement start")
    ts_swap("<C-]>S", "swap_next", "statement.outer", "swap next statement")
    ts_swap("<C-[>S", "swap_previous", "statement.outer", "swap previous statement")

    -- conditional mappings
    ts_select("ii", "conditional.inner", "conditional body")
    ts_select("ai", "conditional.outer", "conditional")
    ts_move("]i", "goto_next_start", "conditional.outer", "next conditional start")
    ts_move("]I", "goto_next_end", "conditional.outer", "next conditional end")
    ts_move("[i", "goto_previous_start", "conditional.outer", "previous conditional start")
    ts_move("[I", "goto_previous_end", "conditional.outer", "previous conditional end")
    ts_swap("<C-]>i", "swap_next", "conditional.inner", "swap next conditional")
    ts_swap("<C-[>i", "swap_previous", "conditional.inner", "swap previous conditional")

    -- loop mappings
    ts_select("io", "loop.inner", "loop body")
    ts_select("ao", "loop.outer", "loop")
    ts_move("]o", "goto_next_start", "loop.outer", "next loop start")
    ts_move("]O", "goto_next_end", "loop.outer", "next loop end")
    ts_move("[o", "goto_previous_start", "loop.outer", "previous loop start")
    ts_move("[O", "goto_previous_end", "loop.outer", "previous loop end")
    ts_swap("<C-]>o", "swap_next", "loop.outer", "swap next loop")
    ts_swap("<C-[>o", "swap_previous", "loop.outer", "swap previous loop")

    -- block mappings
    ts_select("ib", "block.inner", "block body")
    ts_select("ab", "block.outer", "block")
    ts_move("]b", "goto_next_start", "block.outer", "next block start")
    ts_move("]B", "goto_next_end", "block.outer", "next block end")
    ts_move("[b", "goto_previous_start", "block.outer", "previous block start")
    ts_move("[B", "goto_previous_end", "block.outer", "previous block end")
    ts_swap("<C-]>b", "swap_next", "block.inner", "swap next block")
    ts_swap("<C-[>b", "swap_previous", "block.inner", "swap previous block")
  end
})

return M
