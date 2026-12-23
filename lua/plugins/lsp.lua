-- clangd 配置（Neovim 0.11+ 原生 LSP API）
vim.lsp.config('clangd-server', {
    cmd = { 'clangd', '--background-index', '--clang-tidy' },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' },
    root_markers = { '.clangd', 'compile_commands.json', '.git' },
})

vim.lsp.enable('clangd-server')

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
