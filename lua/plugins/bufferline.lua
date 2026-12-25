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
        diagnostics = "nvim_lsp"
    }
}
