-- Lua 使用内置解析器，cpp 会自动安装依赖的 c。
local parsers = { 'cpp', 'cmake', 'make', 'bash', 'json', 'yaml' }
if vim.fn.executable('tree-sitter') == 1 then
    require('nvim-treesitter').install(parsers)
end

vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('UserTreesitter', { clear = true }),
    pattern = { 'c', 'cpp', 'lua', 'cmake', 'make', 'sh', 'bash', 'json', 'yaml' },
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if not lang or not vim.treesitter.language.add(lang) then return end
        if vim.treesitter.query.get(lang, 'highlights') then
            vim.treesitter.start(ev.buf, lang)
        end
        -- 只为 C/C++ 设置折叠，保留其他文件的原有折叠方式。
        if (lang == 'c' or lang == 'cpp') and vim.treesitter.query.get(lang, 'folds') then
            vim.opt_local.foldmethod = 'expr'
            vim.opt_local.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
            vim.opt_local.foldlevel = 99
            vim.b.undo_ftplugin = (vim.b.undo_ftplugin or '') .. ' | setlocal fdm< fde< fdl<'
        end
    end,
})
