-- Sync clipboard between OS and Neovim (deferred to reduce startup time)
vim.api.nvim_create_autocmd('UIEnter', {
  callback = function()
    vim.o.clipboard = 'unnamedplus'
  end,
})

-- Highlight when yanking (copying) text. See `:h vim.hl.hl_op()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  callback = function()
    vim.hl.hl_op()
  end,
})

-- Use installed parsers and fall back to syntax highlighting when unavailable.
vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'c', 'cpp', 'lua' },
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if lang and vim.treesitter.language.add(lang) then
            vim.treesitter.start(ev.buf, lang)
        end
    end,
})
