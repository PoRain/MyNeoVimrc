-- Install third-party plugins via "vim.pack.add()"
vim.pack.add({
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
  -- Fuzzy picker
  'https://github.com/ibhagwan/fzf-lua',
  -- Autocompletion
  'https://github.com/nvim-mini/mini.completion',
  -- Enhanced quickfix/loclist
  'https://github.com/stevearc/quicker.nvim',
  -- Git integration
  'https://github.com/lewis6991/gitsigns.nvim',
  -- Tree plugins
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/nvim-tree/nvim-tree.lua',
  -- Bufferline plugins
  'https://github.com/akinsho/bufferline.nvim',
  'https://github.com/akinsho/toggleterm.nvim',
  -- Hex Edit plugins
  'https://github.com/dharmablade/hexedit.nvim',
})

-- 各插件配置
require('plugins.treesitter')
require('plugins.completion')
require('plugins.fzf')
require('plugins.gitsigns')
require('plugins.quicker')
require('plugins.tree')
require('plugins.bufferline')
require('plugins.toggleterm')
require('plugins.hexedit')

-- Add the "nohlsearch" package to automatically disable search highlighting
vim.cmd('packadd! nohlsearch')
