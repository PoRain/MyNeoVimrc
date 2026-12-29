-- 首次触发搜索时才加载并配置 FZF。
local fzf
local function picker(name)
    return function()
        if not fzf then
            fzf = require('fzf-lua')
            fzf.setup({ fzf_colors = true })
        end
        fzf[name]()
    end
end

local map = vim.keymap.set
map('n', '<leader>ff', picker('files'), { desc = '查找文件' })
map('n', '<leader>fg', picker('live_grep'), { desc = '全局搜索' })
map('n', '<leader>fb', picker('buffers'), { desc = '查找缓冲区' })
map('n', '<leader>fh', picker('help_tags'), { desc = '搜索帮助' })
map('n', '<leader>fw', picker('grep_cword'), { desc = '搜索光标下的单词' })
map('v', '<leader>fw', picker('grep_visual'), { desc = '搜索选中文本' })
map('n', '<leader>fk', picker('keymaps'), { desc = '搜索快捷键' })
map('n', '<leader>ds', picker('lsp_document_symbols'), { desc = '文件符号' })
map('n', '<leader>ws', picker('lsp_live_workspace_symbols'), { desc = '工作区符号' })
map('n', '<leader>ld', picker('diagnostics_workspace'), { desc = '工作区诊断' })
