-- LSP 快捷键：在服务器挂载到 buffer 时按 buffer 绑定
-- （修复了原配置中 `buffer = bufnr` 未定义的 bug）
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true }),
  callback = function(ev)
    local opts = { noremap = true, silent = true, buffer = ev.buf }

    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)      -- 跳转到定义
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)     -- 跳转到声明
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)      -- 查找所有引用
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)  -- 跳转到实现
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)            -- 悬浮文档
    vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts) -- 函数签名
  end,
})

-- Nvim Tree keymap
vim.keymap.set({ 'n' }, '<leader>e', ':NvimTreeToggle<CR>', { noremap = true, silent = true, desc = 'Toggle File Tree' })
vim.keymap.set({ 'n' }, '<leader>r', ':NvimTreeFindFile<CR>', { noremap = true, silent = true, desc = 'Reveal Current File' })

-- FZF 常用搜索快捷键（C++ 项目全局搜关键词）
vim.keymap.set('n', '<leader>ff', require('fzf-lua').files, { desc = 'Find files' })
vim.keymap.set('n', '<leader>fg', require('fzf-lua').live_grep, { desc = 'Live grep' })
vim.keymap.set('n', '<leader>fb', require('fzf-lua').buffers, { desc = 'Buffers' })
vim.keymap.set('n', '<leader>fh', require('fzf-lua').help_tags, { desc = 'Help tags' })
vim.keymap.set('n', '<leader>fw', require('fzf-lua').grep_cword, { desc = 'Grep word under cursor' })
vim.keymap.set('v', '<leader>fw', require('fzf-lua').grep_visual, { desc = 'grep visual selection' })

-- Bufferline keymap
vim.keymap.set("n", "<leader>l", "<Cmd>BufferLineCycleNext<CR>", { silent = true, desc = "下一个标签" })
vim.keymap.set("n", "<leader>h", "<Cmd>BufferLineCyclePrev<CR>", { silent = true, desc = "上一个标签" })
vim.keymap.set("n", "<leader>q", "<Cmd>bdelete<CR>", { silent = true, desc = "关闭当前标签" })

vim.keymap.set("n", "<leader>L", "<Cmd>BufferLineMoveNext<CR>", { silent = true, desc = "移动到下一个位置" })
vim.keymap.set("n", "<leader>H", "<Cmd>BufferLineMovePrev<CR>", { silent = true, desc = "移动到上一个位置" })
