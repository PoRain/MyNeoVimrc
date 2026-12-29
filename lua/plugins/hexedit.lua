require('hexedit').setup({ open_cmd = 'vsplit' })

local map = vim.keymap.set
map('n', '<leader>hv', '<Cmd>HexView<CR>', { silent = true, desc = '打开 Hex 预览' })
map('n', '<leader>hn', '<Cmd>HexPageNext<CR>', { silent = true, desc = 'Hex 下一页' })
map('n', '<leader>hp', '<Cmd>HexPagePrev<CR>', { silent = true, desc = 'Hex 上一页' })
