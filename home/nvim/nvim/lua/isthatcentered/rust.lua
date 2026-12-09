local augroup = vim.api.nvim_create_augroup('isthatcentered_rust', { clear = true })

-- Cargo progress lines that `compiler cargo` lets through as file-less entries.
-- File-less entries matching nothing here (e.g. a broken Cargo.toml) are kept.
local cargo_summaries = {
  '^`[^`]+` %b() generated %d+ warnings?', -- `crate` (lib test) generated 3 warnings (run `cargo fix ...`)
  '^build failed, waiting for other jobs to finish',
}

local function is_cargo_summary(item)
  if item.bufnr ~= 0 then
    return false
  end
  for _, pattern in ipairs(cargo_summaries) do
    if item.text:match(pattern) then
      return true
    end
  end
  return false
end

local function typecheck()
  vim.cmd 'silent make!'
  local items = vim.tbl_filter(function(item)
    return not is_cargo_summary(item)
  end, vim.fn.getqflist())
  vim.fn.setqflist({}, 'r', { items = items })
  vim.cmd 'cwindow'
end

vim.api.nvim_create_autocmd('FileType', {
  group = augroup,
  pattern = 'rust',
  callback = function(event)
    vim.api.nvim_buf_call(event.buf, function()
      vim.cmd 'compiler cargo'
      -- --keep-going: report every failing crate, not just the first one
      vim.opt_local.makeprg = 'cargo check --workspace --all-targets --keep-going --message-format=short'
    end)

    vim.keymap.set('n', '<leader>ck', typecheck, { buffer = event.buf, desc = 'Rust Type Check' })
  end,
})
