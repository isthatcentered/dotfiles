local augroup = vim.api.nvim_create_augroup('isthatcentered_rust', { clear = true })

local function typecheck()
  vim.cmd 'silent make!'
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
