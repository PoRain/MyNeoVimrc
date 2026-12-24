-- Set <space> as the leader key
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '

require('config.options')

-- 插件
require('plugins')

-- 核心配置
require('config.keymaps')

-- AUTOCOMMANDS (全局，不依赖插件)
-- Highlight when yanking (copying) text. See `:h vim.hl.hl_op()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  callback = function()
    vim.hl.hl_op()
  end,
})

-- USER COMMANDS
-- :GitBlameLine - print the git blame for the current line
vim.api.nvim_create_user_command('GitBlameLine', function()
  local line_number = vim.fn.line('.')
  local filename = vim.api.nvim_buf_get_name(0)
  print(vim.system({ 'git', 'blame', '-L', line_number .. ',+1', filename }):wait().stdout)
end, { desc = 'Print the git blame for the current line' })

-- Add the "nohlsearch" package to automatically disable search highlighting
vim.cmd('packadd! nohlsearch')
