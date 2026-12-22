require('fzf-lua').setup { fzf_colors = true }

-- 常用搜索快捷键（C++ 项目全局搜关键词）
vim.keymap.set('n', '<leader>ff', require('fzf-lua').files, { desc = 'Find files' })
vim.keymap.set('n', '<leader>fg', require('fzf-lua').live_grep, { desc = 'Live grep' })
vim.keymap.set('n', '<leader>fb', require('fzf-lua').buffers, { desc = 'Buffers' })
vim.keymap.set('n', '<leader>fh', require('fzf-lua').help_tags, { desc = 'Help tags' })
vim.keymap.set('n', '<leader>fw', require('fzf-lua').grep_cword, { desc = 'Grep word under cursor' })
vim.keymap.set('v', '<leader>fw', require('fzf-lua').grep_visual, { desc = 'grep visual selection' })
