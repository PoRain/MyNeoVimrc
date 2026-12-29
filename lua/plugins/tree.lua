-- 禁用 netrw，改用 nvim-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require('nvim-tree').setup {
    filters = {
        dotfiles = true,
        git_ignored = false,
    }
}

local map = vim.keymap.set
map('n', '<leader>to', ':NvimTreeToggle<CR>', { silent = true, desc = '开关文件树' })
map('n', '<leader>tf', ':NvimTreeFindFile<CR>', { silent = true, desc = '定位当前文件' })
