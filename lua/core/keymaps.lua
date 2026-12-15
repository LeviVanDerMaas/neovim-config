-- vim: set foldmethod=marker:
local km = vim.keymap

-- Set these very early as keymaps expand <leader> upon definition
vim.g.mapleader = " "
vim.g.maplocalleader = " "

--{{{ MAP: <Leader>w and <Leader>W to :w and :wa
km.set("n", "<Leader>w", "<Cmd>:w<CR>")
km.set("n", "<Leader>W", "<Cmd>:wa<CR>")
--}}}

--{{{ MAP: <Up> and <Down> to gk and gj
-- Mainly useful when 'wrap' is set
km.set({"", "i"}, "<Down>", function() vim.cmd("norm! " .. vim.v.count1 .. "gj") end)
km.set({"", "i"}, "<Up>",   function() vim.cmd("norm! " .. vim.v.count1 .. "gk") end)
--}}}

--{{{ MAP: CTRL-ENTER and CTRL-BACKPSPACE insert lines below and above in normal or insert mode
km.set("n", "<C-CR>", "]<Space>", { remap = true }) -- Comes from default mapping
km.set("n", "<C-BS>", "[<Space>", { remap = true }) -- Comes from default mapping
--}}}

--{{{ MAP: ALT-h/j/k/l to CTRL-W+h/j/k/l; eases moving between Vim windows
km.set({"n", "v"}, "<A-h>", "<C-w>h")
km.set({"n", "v"}, "<A-Left>", "<C-w><Left>")
km.set({"n", "v"}, "<A-j>", "<C-w>j")
km.set({"n", "v"}, "<A-Down>", "<C-w><Down>")
km.set({"n", "v"}, "<A-k>", "<C-w>k")
km.set({"n", "v"}, "<A-Up>", "<C-w><Up>")
km.set({"n", "v"}, "<A-l>", "<C-w>l")
km.set({"n", "v"}, "<A-Right>", "<C-w><Right>")
--}}}

--{{{ MAP: <Home> and <End> to _ and g_, <Shift> for original behaviour.
km.set({"", "i"}, "<Home>", "<Cmd>norm! _<CR>")
km.set({"", "i"}, "<End>",  "<Cmd>norm! g_<CR>")
km.set({"", "i"}, "<S-Home>", "<Home>")
km.set({"", "i"}, "<S-End>", "<End>")
--}}}

--{{{ MAP: Add standard CTRL-BACKSPACE and CTRL-DELETE behaviours to insert mode
km.set("i", "<C-BS>", "<C-w>")
km.set("i", "<C-Del>", "<C-o>\"_de")
--}}}

--{{{ MAP: Add ALT-ENTER and ALT-BACKSPACE in insert modes for manipulation around linebreaks
-- Insert newline without moving cursor; applies indenting logic.
km.set("i", "<A-CR>", function()
  local pos = vim.api.nvim_win_get_cursor(0)
  local row, col = unpack(pos)

  -- Insert the newline and follow to then apply proper indentation
  vim.api.nvim_put({ "", "" }, "c", false, true)
  vim.cmd [[normal! ==]]

  -- Restore cursor, then apply proper indentation (feedkey is needed to get a
  -- newline to actually proc proper indentation and set the cursor at the end)
  vim.api.nvim_win_set_cursor(0, pos)
  if col > 1 and vim.api.nvim_get_current_line():match("^%s*$") then
    vim.api.nvim_buf_set_lines(0, row - 1, row, false, {})
    vim.cmd [[exe "normal! k$"]]
    vim.api.nvim_feedkeys(vim.keycode "<C-o>$<CR>", "n", false)
  else
    vim.cmd [[normal! ==]]
    vim.api.nvim_feedkeys(vim.keycode "<C-o>$", "n", false)
  end
end)

-- Delete everything up to last non-blank char of previous line (or indent if empty)
km.set("i", "<A-BS>", function()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local line = vim.api.nvim_get_current_line()
  local after = line:sub(col + 1)
  if row == 1 then
    vim.api.nvim_set_current_line(after)
    vim.api.nvim_win_set_cursor(0, {1, 0})
    return
  end
  local prev = vim.api.nvim_buf_get_lines(0, row - 2, row - 1, false)[1]
  local prefix = prev:match("^(.-)%s*$")
  if prefix ~= "" then
    vim.api.nvim_buf_set_lines(0, row - 2, row, false, { prefix .. " " .. after })
    vim.api.nvim_win_set_cursor(0, { row - 1, #prefix + 1 })
  else
    vim.api.nvim_buf_set_lines(0, row - 2, row, false, { (after:gsub("^%s+", "")) })
    vim.api.nvim_win_set_cursor(0, { row - 1, 0 })
    vim.cmd("normal! ==")
    local indent = #vim.api.nvim_get_current_line():match("^%s*")
    vim.api.nvim_win_set_cursor(0, { row - 1, indent })
  end
end)
--}}}

--{{{ MAP: ALT+operator as shortcut to blackhole register
km.set("v", "<M-p>", '"_p') -- Synonym for v_P
km.set("", "<M-d>", '"_d')
km.set("", "<M-x>", '"_x')
km.set("", "<M-c>", '"_c')
km.set("", "<M-s>", '"_s')
-- Also allows ALT to be held for both presses of a double operator for blackhole
km.set("", "<M-d><M-d>", '"_dd')
km.set("", "<M-x><M-x>", '"_xx')
km.set("", "<M-c><M-c>", '"_cc')
km.set("", "<M-s><M-s>", '"_ss')
--}}}

--{{{ MAP: make cc use blackhole if no non-blank chars are affected
-- Mainly useful to make use of "cc's" autoindent behaviour.
km.set("n", "cc", function()
  local lnum = vim.fn.line(".")
  local lines = vim.fn.getline(lnum, lnum + (vim.v.count1 - 1))
  return vim.fn.match(lines, [[\S]]) == -1 and '"_cc' or 'cc'
end, { expr = true })
--}}}

--{{{ MAP: CTRL+j mimics J but keeps individual paragraphs separated
-- Implemented with hack: "gw" essentially does this if textwidth is at least as wide as the widest line
local function mapRHSwithMaxTextwidth(keys)
  local tw = vim.bo.textwidth
  return table.concat {
    "<Cmd>setl textwidth=0x7fffffff<CR>",
    keys,
    "<Cmd>setl textwidth=", tw, "<CR>"
  }
end

km.set("n", "<C-j>", function()
  return mapRHSwithMaxTextwidth(vim.v.count1 .. "gwap")
end, { expr = true, desc = "Intra-join paragraphs" })

km.set("v", "<C-j>", function()
  return mapRHSwithMaxTextwidth("gw")
end, { expr = true, desc = "Intra-join paragraphs" })
--}}}

--{{{ MAP: <leader>+h/H for search highlight shortcuts.
km.set("", "<leader>h", function ()
  if vim.v.hlsearch == 0 then
  -- Setting this also sets v:hlsearch to 1.
    vim.o.hlsearch = true
  else
    -- Disable highlights but not "hlsearch" option
    vim.v.hlsearch = 0
  end
end, { silent = true; desc = "Toggle search highlights" })

km.set("", "<leader>H", function ()
  vim.o.hlsearch = not vim.o.hlsearch
  local hl_str = (vim.o.hlsearch and "Enabled") or "Disabled"
  vim.notify(string.format('%s search highlighting ("hlsearch")', hl_str))
end, { desc = 'Toggle "hlsearch" option' })
--}}}

--{{{ MAP: ALT+q repeats the last used macro
vim.keymap.set('n', '<M-q>', function()
  local reg = vim.fn.reg_recorded()
  return reg == '' and '' or ('@' .. reg)
end, { expr = true })
--}}}

--{{{ TEXT OBJECT: all text in buffer (inner trims blank lines but preserves indent)
km.set({"v", "o"}, "al", function()
  vim.cmd [[
    exec "normal! \e\e"
    keepjumps normal! gg0vG$
  ]]
end, { silent = true, desc = "[a]ll" })

km.set({"v", "o"}, "il", function ()
  vim.cmd [[
    exec "normal! \e\e"
    keepjumps normal! gg0
    call search('\S', 'c')
    keepjumps normal! 0vG$
    call search('\S', 'bc')
  ]]
end, { silent = true, desc = "[a]ll, trim blank lines" })
--}}}

--{{{ OPERATOR: gl to trim all blank characters at end of line
function TrimOverLastMotion()
  local curcol = vim.fn.virtcol(".", true)[1]
  local motion_start = vim.api.nvim_buf_get_mark(0, "[")[1]
  local motion_end = vim.api.nvim_buf_get_mark(0, "]")[1]
  -- Handles edge case of same line motions on empty line
  if motion_start > motion_end then
    vim.api.nvim_buf_set_mark(0, "]", motion_start, 0, {})
  end

  -- This does the actual trimming on the motion's area.
  -- Prefer using \+ over * atom here. Eventhough the effect of the substituion
  -- is the same, with \+  this only matches on lines where there actually are
  -- blank characters at the end, whereas with * this matches all lines. As a
  -- result, the latter will cause the buffer's modified flag to be set and
  -- this command to be added to the undo stack even if no actual changes are
  -- made; the former does not have this issue.
  vim.cmd [[silent keeppatterns '[,']s/\s\+$//ge]]

  -- Move to the line where the motion started and according to 'startofline'
  -- set the cursor's column. This mimics the behaviour of other operators,
  -- whereas the substitution would move you only to the first non-blank of
  -- the last line where the substitution pattern matched.
  -- NOTE: In visual line-wise mode this behaves inconsistently depending on what end
  -- the cursor is in visual mode, but this *is* consistent with several other operators.
  vim.api.nvim_win_set_cursor(0, { motion_start, 0 })
  vim.cmd ("norm! " .. (vim.o.startofline and "^" or (curcol .. "|")))
end

km.set({"n", "x"}, "gl", function ()
  vim.o.operatorfunc = "v:lua.TrimOverLastMotion"
  return "g@"
end, { expr = true, silent = true, desc = "Trim" })
--}}}
