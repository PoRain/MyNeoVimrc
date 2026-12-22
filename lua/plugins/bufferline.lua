vim.opt.termguicolors=true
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
    }
}

vim.keymap.set("n", "<leader>l", "<Cmd>BufferLineCycleNext<CR>", { silent = true, desc = "下一个标签" })
vim.keymap.set("n", "<leader>h", "<Cmd>BufferLineCyclePrev<CR>", { silent = true, desc = "上一个标签" })
vim.keymap.set("n", "<leader>q", "<Cmd>bdelete<CR>", { silent = true, desc = "关闭当前标签" })

vim.keymap.set("n", "<leader>L", "<Cmd>BufferLineMoveNext<CR>", { silent = true, desc = "移动到下一个位置" })
vim.keymap.set("n", "<leader>H", "<Cmd>BufferLineMovePrev<CR>", { silent = true, desc = "移动到上一个位置" })
