local augroup = vim.api.nvim_create_augroup("core.util.make_cachable", { clear = false })
local cache_indexers = {
  global = function() return 0 end,
  window = vim.api.nvim_get_current_win,
  buffer = vim.api.nvim_get_current_buf
}

--- Given `callback`, return a wrapper function that caches its return value
--- until any of the `events` occur. `nil` cannot be cached
---@param callback fun(): boolean | number | string | table | userdata
---@param events string|string[]
---@param opts? { pattern?: string, group?: integer | string, name?: string, locality?: "global" | "window" | "buffer", on_event?: fun() }
return function(callback, events, opts)
  opts = opts or {}
  opts.group = opts.group or augroup
  opts.locality = opts.locality or "global"
  opts.on_event = opts.on_event or function() end

  local cache = {}
  local cache_index = cache_indexers[opts.locality]

  vim.api.nvim_create_autocmd(events, {
    desc = "Release cache for statusline component: " .. (opts.name or "anonymous"),
    group = opts.group,
    pattern = opts.pattern,
    callback = function()
      cache = {}
      opts.on_event()
    end
  })
  if opts.locality ~= "global" then
    local release_event = opts.locality == "window" and "WinClosed" or "BufDelete"
    local release_callback

    if opts.locality == "window" then
      release_event = "WinClosed"
      release_callback = function(ev) cache[tonumber(ev.match)] = nil end
    else
      release_event = "BufDelete"
      release_callback = function(ev) cache[ev.buf] = nil end
    end

    vim.api.nvim_create_autocmd(release_event, {
      desc = "Release local cache for: " .. (opts.name or "anonymous"),
      group = opts.group,
      callback = function(ev)
        release_callback(ev)
        opts.on_event()
      end
    })
  end

  return function()
    local ci = cache_index()
    local val = cache[ci]
    if val == nil then
      val = callback()
      cache[ci] = val
    end
    return val
  end
end
