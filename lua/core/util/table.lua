local M = {}

-- For the largest prefix of `k` that is a key in `t`, return its value.
-- `nil` if there is no such key.
function M.getLargestPrefix (t, k)
  for i = #k - 1, 1, -1 do
    local prefix = k:sub(1, i)
    local value = rawget(t, prefix)
    if value then
      return value
    end
  end
  return nil
end

return M
