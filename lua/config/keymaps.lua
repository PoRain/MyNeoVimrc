-- See `:h vim.keymap.set()`

-------------------------------------------------------------------------
---------------------------- User Keymap Begin --------------------------
-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- Navigate between windows with Alt + hjkl (all modes)
vim.keymap.set({ 't', 'i' }, '<C-w>h', '<C-\\><C-n><C-w>h')
vim.keymap.set({ 't', 'i' }, '<C-w>j', '<C-\\><C-n><C-w>j')
vim.keymap.set({ 't', 'i' }, '<C-w>k', '<C-\\><C-n><C-w>k')
vim.keymap.set({ 't', 'i' }, '<C-w>l', '<C-\\><C-n><C-w>l')

-- resize window
vim.keymap.set({ 'n' }, '<C-Left>', ':vertical resize -2<CR>', { desc = 'Decrease height' })
vim.keymap.set({ 'n' }, '<C-Right>', ':vertical resize +2<CR>', { desc = 'Increase height' })
vim.keymap.set({ 'n' }, '<C-Down>', ':resize +2<CR>', { desc = 'Increase width' })
vim.keymap.set({ 'n' }, '<C-Up>', ':resize -2<CR>', { desc = 'Decrease width' })

-- set error info
vim.keymap.set({ 'n' }, 'ge', vim.diagnostic.open_float, { desc = 'Show diagnostic error message' })

-- set s///g keymap
vim.keymap.set({ 'x', 'n' }, '<leader>r', ':s//g<Left><Left>', { desc = 'select range to modify' })
-----------------------------User Keymap End-----------------------------
-------------------------------------------------------------------------

-------------------------------------------------------------------------
--------------------------- Plugins Keymap ------------------------------
-- LSP 快捷键：在服务器挂载到 buffer 时按 buffer 绑定
-- （修复了原配置中 `buffer = bufnr` 未定义的 bug）
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true }),
  callback = function(ev)
    local opts = { noremap = true, silent = true, buffer = ev.buf }

    vim.keymap.set('n', '<leader>gd', vim.lsp.buf.definition, opts)      -- 跳转到定义
    vim.keymap.set('n', '<leader>gD', vim.lsp.buf.declaration, opts)     -- 跳转到声明
    vim.keymap.set('n', '<leader>gr', vim.lsp.buf.references, opts)      -- 查找所有引用
    vim.keymap.set('n', '<leader>gi', vim.lsp.buf.implementation, opts)  -- 跳转到实现
    vim.keymap.set('n', '<leader>gk', vim.lsp.buf.hover, opts)            -- 悬浮文档
    vim.keymap.set('n', '<leader>gK', vim.lsp.buf.signature_help, opts) -- 函数签名
  end,
})

-- Nvim Tree keymap
vim.keymap.set({ 'n' }, '<leader>to', ':NvimTreeToggle<CR>', { noremap = true, silent = true, desc = 'Toggle File Tree' })
vim.keymap.set({ 'n' }, '<leader>tf', ':NvimTreeFindFile<CR>', { noremap = true, silent = true, desc = 'Reveal Current File' })

-- FZF 常用搜索快捷键（C++ 项目全局搜关键词）
vim.keymap.set('n', '<leader>ff', require('fzf-lua').files, { desc = 'Find files' })
vim.keymap.set('n', '<leader>fg', require('fzf-lua').live_grep, { desc = 'Live grep' })
vim.keymap.set('n', '<leader>fb', require('fzf-lua').buffers, { desc = 'Buffers' })
vim.keymap.set('n', '<leader>fh', require('fzf-lua').help_tags, { desc = 'Help tags' })
vim.keymap.set('n', '<leader>fw', require('fzf-lua').grep_cword, { desc = 'Grep word under cursor' })
vim.keymap.set('v', '<leader>fw', require('fzf-lua').grep_visual, { desc = 'grep visual selection' })

-- Bufferline keymap
vim.keymap.set("n", "<A-h>", "<Cmd>BufferLineCyclePrev<CR>", { silent = true, desc = "上一个标签" })
vim.keymap.set("n", "<A-l>", "<Cmd>BufferLineCycleNext<CR>", { silent = true, desc = "下一个标签" })
vim.keymap.set("n", "<A-k>", "<Cmd>BufferLineMovePrev<CR>", { silent = true, desc = "移动到上一个位置" })
vim.keymap.set("n", "<A-j>", "<Cmd>BufferLineMoveNext<CR>", { silent = true, desc = "移动到下一个位置" })
vim.keymap.set("n", "<A-q>", "<Cmd>bdelete<CR>", { silent = true, desc = "关闭当前标签" })

-- Hex Edit keymap
vim.keymap.set("n", "<leader>hv", "<Cmd>HexView<CR>", { silent = true, desc = "打开 Hex 预览" })
vim.keymap.set("n", "<leader>hn", "<Cmd>HexPageNext<CR>", { silent = true, desc = "Hex 下一页" })
vim.keymap.set("n", "<leader>hp", "<Cmd>HexPagePrev<CR>", { silent = true, desc = "Hex 上一页" })
--------------------------- Plugins Keymap End --------------------------
-------------------------------------------------------------------------
