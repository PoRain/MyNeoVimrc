-- clangd 配置（Neovim 0.11+ 原生 LSP API）
vim.lsp.config('clangd-server', {
    cmd = { 'clangd', '--background-index=1', '--clang-tidy', '--limit-references=0', '--limit-results=0' },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' },
    root_markers = { '.clangd', 'compile_commands.json', '.git' },
})

vim.lsp.enable('clangd-server')
