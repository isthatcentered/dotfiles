local quickfix_nav = require 'isthatcentered.quickfix_nav'

describe('isthatcentered.quickfix_nav', function()
  local directory
  local original_notify
  local notifications

  local function create_file(name)
    local path = directory .. '/' .. name
    local lines = {}
    for i = 1, 20 do
      lines[i] = name .. ' line ' .. i
    end
    vim.fn.writefile(lines, path)
    return path
  end

  local function location(name, lnum)
    return { filename = directory .. '/' .. name, lnum = lnum, col = 1, text = name .. ':' .. lnum }
  end

  -- What `cargo check` emits between real diagnostics: recognised lines with no file.
  local function summary(text)
    return { text = text, valid = true }
  end

  local function set_quickfix(items)
    vim.fn.setqflist({}, 'r', { items = items })
  end

  local function current_position()
    return vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ':t') .. ':' .. vim.api.nvim_win_get_cursor(0)[1]
  end

  before_each(function()
    directory = vim.fn.tempname()
    vim.fn.mkdir(directory, 'p')
    create_file 'a.rs'
    create_file 'b.rs'
    notifications = {}
    original_notify = vim.notify
    vim.notify = function(message)
      table.insert(notifications, message)
    end
  end)

  after_each(function()
    vim.notify = original_notify
    vim.fn.setqflist({}, 'r', { items = {} })
    vim.cmd 'silent! %bwipeout!'
    vim.fn.delete(directory, 'rf')
  end)

  it('steps over entries without a file when going forward', function()
    set_quickfix {
      location('a.rs', 3),
      summary '`a` (lib) generated 1 warning',
      summary 'could not compile `a` (lib) due to 1 previous error',
      location('b.rs', 7),
    }
    vim.cmd 'cc 1'

    quickfix_nav.next()

    assert.are.equal('b.rs:7', current_position())
  end)

  it('steps over entries without a file when going backward', function()
    set_quickfix {
      location('a.rs', 3),
      summary '`a` (lib) generated 1 warning',
      location('b.rs', 7),
    }
    vim.cmd 'cc 3'

    quickfix_nav.previous()

    assert.are.equal('a.rs:3', current_position())
  end)

  it('wraps around past trailing entries without a file', function()
    set_quickfix {
      location('a.rs', 3),
      location('b.rs', 7),
      summary 'build failed, waiting for other jobs to finish...',
    }
    vim.cmd 'cc 2'

    quickfix_nav.next()

    assert.are.equal('a.rs:3', current_position())
  end)

  it('wraps backward from the first entry to the last one with a file', function()
    set_quickfix {
      location('a.rs', 3),
      location('b.rs', 7),
      summary 'build failed, waiting for other jobs to finish...',
    }
    vim.cmd 'cc 1'

    quickfix_nav.previous()

    assert.are.equal('b.rs:7', current_position())
  end)

  it('keeps advancing when the current entry has no file', function()
    set_quickfix {
      location('a.rs', 3),
      summary '`a` (lib) generated 1 warning',
      location('b.rs', 7),
    }
    vim.cmd 'cc 1'
    vim.fn.setqflist({}, 'a', { idx = 2 })

    quickfix_nav.next()

    assert.are.equal('b.rs:7', current_position())
  end)

  it('returns to the current entry first when the cursor has moved away from it', function()
    set_quickfix {
      location('a.rs', 3),
      location('b.rs', 7),
    }
    vim.cmd 'cc 1'
    vim.api.nvim_win_set_cursor(0, { 10, 0 })

    quickfix_nav.next()

    assert.are.equal('a.rs:3', current_position())
  end)

  it('warns instead of looping when no entry has a file', function()
    set_quickfix {
      summary '`a` (lib) generated 1 warning',
      summary 'build failed, waiting for other jobs to finish...',
    }

    quickfix_nav.next()
    quickfix_nav.previous()

    assert.are.same({ 'Quickfix list has no locations', 'Quickfix list has no locations' }, notifications)
  end)

  it('warns when the list is empty', function()
    set_quickfix {}

    quickfix_nav.next()

    assert.are.same({ 'Quickfix list is empty' }, notifications)
  end)
end)
