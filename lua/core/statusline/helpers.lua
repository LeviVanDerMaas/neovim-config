local M = {}

-- Get the width of the statusline
function M.width()
  if vim.o.laststatus == 3 then
    return  vim.o.columns
  else
    return vim.api.nvim_win_get_width(0)
  end
end

-- Computes the minimum number of colums needed to cover at least `n` percent of the screen.
function M.width_percent_to_columns(p)
  return math.ceil(p * vim.api.nvim_win_get_width(0))
end

-- Like `M.width_percent_to_columns` but clamps the returned value.
-- By default `min` is 1 and `max` is 50.
function M.clamp_width_percent_to_columns(p, min, max)
  min = min or 1
  max =  max or 50

  local cols = math.ceil(p * vim.api.nvim_win_get_width(0))
  cols = cols >= min and cols or min
  cols = cols <= max and cols or max
  return cols
end


function M.in_insert_or_replace_mode()
  local mode = vim.api.nvim_get_mode().mode:sub(1, 1)
  return mode == "i" or mode == "R"
end

function M.current_window_is_active()
    local winid = vim.api.nvim_get_current_win()
    local curwin = tonumber(vim.g.actual_curwin)
    return winid == curwin
end

return M
