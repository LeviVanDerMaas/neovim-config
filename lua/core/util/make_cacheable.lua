local unpack = table.unpack or unpack
local function pack (...)
  return { n = select("#", ...), ... }
end

-- How the cache key is determined for each scope.
local GLOBAL = {}
local scope_keys = {
  global = function () return GLOBAL end,
  window = vim.api.nvim_get_current_win,
  buffer = vim.api.nvim_get_current_buf,
}

-- Returns a wrapper around `fn`, a function that takes no arguments, which
-- caches the return value(s) of `fn` the first time the wrapper is called;
-- later calls return the cached value(s) without calling `fn` again. The
-- cache is invalidated whenever one of the autocommand `events` fires, after
-- which the next call computes and caches a fresh value.
--
-- `events` is an event name or a list of event names (see `:h autocmd-events`).
--
-- `opts` is an optional table with the fields:
--   - `scope` ("global"|"window"|"buffer", default "global"): whether a single
--     value is cached globally, or a separate value is cached for each window
--     or each buffer (keyed by the current window or buffer at the time of
--     the call). Invalidation always clears the cache for all windows and
--     buffers.
--   - `pattern` (string|string[], optional): autocommand pattern(s) that the
--     invalidating events must match (see `:h autocmd-pattern`).
--
-- Returns the wrapper and a function that invalidates the cache manually.
--
-- Example:
--   local get_branch = require "core.util.make_cacheable" (
--     compute_branch, { "BufEnter", "FocusGained" }, { scope = "buffer" }
--   )
return function (fn, events, opts)
  opts = opts or {}
  local scope = opts.scope or "global"
  local get_key = scope_keys[scope]
  if not get_key then
    error("make_cacheable: invalid scope '" .. tostring(scope)
      .. "', expected 'global', 'window' or 'buffer'", 2)
  end

  -- Each entry is a packed table of return values (`n` holds the count) so
  -- that `nil` and multiple return values are cached correctly.
  local cache = {}

  local function invalidate ()
    cache = {}
  end

  local group = vim.api.nvim_create_augroup("CoreUtilMakeCacheable", { clear = false })

  vim.api.nvim_create_autocmd(events, {
    group = group,
    pattern = opts.pattern,
    callback = invalidate,
  })

  -- Drop entries of windows/buffers that no longer exist, so the cache does
  -- not grow indefinitely and a reused handle never sees stale values.
  if scope == "buffer" then
    vim.api.nvim_create_autocmd("BufWipeout", {
      group = group,
      callback = function (args)
        cache[args.buf] = nil
      end,
    })
  elseif scope == "window" then
    vim.api.nvim_create_autocmd("WinClosed", {
      group = group,
      callback = function (args)
        local win = tonumber(args.match)
        if win then
          cache[win] = nil
        end
      end,
    })
  end

  return function ()
    local key = get_key()
    local entry = cache[key]
    if entry == nil then
      entry = pack(fn())
      cache[key] = entry
    end
    return unpack(entry, 1, entry.n)
  end, invalidate
end
