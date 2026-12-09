-- Quickfix navigation that wraps around, returns to the current entry first
-- when the cursor has wandered off it, and steps over entries that have no
-- file (e.g. cargo's "`crate` (lib) generated 3 warnings" summaries).
local M = {}

local function has_location(item)
  return item ~= nil and item.valid == 1 and item.bufnr ~= 0
end

local function cursor_is_on(item)
  if item.bufnr ~= vim.api.nvim_get_current_buf() then
    return false
  end
  if item.lnum == 0 then
    return true
  end

  local cursor = vim.api.nvim_win_get_cursor(0)
  return item.lnum == cursor[1] and (item.col == 0 or item.col == cursor[2] + 1)
end

---@param direction 1|-1
local function step(direction)
  local quickfix = vim.fn.getqflist { idx = 0, items = 0, size = 0 }

  if quickfix.size == 0 then
    vim.notify('Quickfix list is empty', vim.log.levels.WARN)
    return
  end

  local current = quickfix.items[quickfix.idx]
  if has_location(current) and not cursor_is_on(current) then
    vim.cmd('cc ' .. quickfix.idx)
    return
  end

  local index = quickfix.idx
  for _ = 1, quickfix.size do
    index = (index - 1 + direction) % quickfix.size + 1
    if has_location(quickfix.items[index]) then
      vim.cmd('cc ' .. index)
      return
    end
  end

  vim.notify('Quickfix list has no locations', vim.log.levels.WARN)
end

function M.next()
  step(1)
end

function M.previous()
  step(-1)
end

return M
