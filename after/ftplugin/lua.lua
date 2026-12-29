vim.opt_local.wrap = false
vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.softtabstop = 2
vim.opt_local.expandtab = true
vim.b.undo_ftplugin = (vim.b.undo_ftplugin or '') .. ' | setlocal wrap< ts< sw< sts< et<'
