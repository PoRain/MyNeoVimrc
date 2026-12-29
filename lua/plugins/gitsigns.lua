require('gitsigns').setup {}

-- :GitBlameLine - print the git blame for the current line
vim.api.nvim_create_user_command('GitBlameLine', function()
  require('gitsigns').blame_line({ full = true })
end, { desc = 'Print the git blame for the current line' })

local map = vim.keymap.set
map('n', '<leader>gb', '<Cmd>GitBlameLine<CR>', { desc = '当前行 Git Blame' })
