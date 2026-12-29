-- See `:h vim.o` / `:h option-list`
vim.opt.mouse = ""
vim.o.number = true          -- Show line numbers
vim.o.relativenumber = true  -- Relative line numbers

-- 透明度设置
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })       -- 主编辑区背景透明
vim.api.nvim_set_hl(0, 'Search', { fg = '#e0af68', underline = true })
vim.api.nvim_set_hl(0, 'IncSearch', { fg = '#1a1b26', bg = '#ff9e64' })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })  -- 浮动窗口背景透明

-- Searching
vim.o.ignorecase = true  -- Case-insensitive UNLESS \C or capital letters
vim.o.smartcase = true

vim.o.cursorline = true  -- Highlight cursor line
vim.o.scrolloff = 10     -- Keep 10 lines above/below cursor
vim.o.list = true        -- Show <tab> and trailing spaces
vim.o.confirm = true     -- Confirm before discarding unsaved changes

-- Indentation: 4 spaces instead of tab
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

-- True color
vim.opt.termguicolors = true

vim.opt.undofile = true
vim.opt.signcolumn = 'yes'
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.inccommand = 'split'
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400
vim.opt.completeopt = { 'menu', 'menuone', 'noselect' }
vim.opt.sidescrolloff = 8
