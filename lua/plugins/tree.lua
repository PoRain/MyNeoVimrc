-- 禁用 netrw，改用 nvim-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require('nvim-tree').setup {
    filters = {
        dotfiles = true,
        git_ignored = false,
    }
}

-- nvim-web-devicons（需要 Nerd Font：https://www.nerdfonts.com/font-downloads）
require('nvim-web-devicons').setup {}
require('nvim-web-devicons').get_icons()
