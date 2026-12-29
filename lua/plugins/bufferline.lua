require("bufferline").setup{
    options = {
        mode = "buffers",
        offsets = {
            {
                filetype = "NvimTree",
                text = "File Explorer",
                highlight = "Directory",
                text_align = "center",
                separator = true,
            }
        },
        diagnostics = "nvim_lsp"
    }
}

local map = vim.keymap.set
map('n', '<A-h>', '<Cmd>BufferLineCyclePrev<CR>', { silent = true, desc = '上一个缓冲区' })
map('n', '<A-l>', '<Cmd>BufferLineCycleNext<CR>', { silent = true, desc = '下一个缓冲区' })
map('n', '<A-k>', '<Cmd>BufferLineMovePrev<CR>', { silent = true, desc = '移动到上一个位置' })
map('n', '<A-j>', '<Cmd>BufferLineMoveNext<CR>', { silent = true, desc = '移动到下一个位置' })
map('n', '<A-q>', '<Cmd>bdelete<CR>', { silent = true, desc = '关闭当前缓冲区' })
