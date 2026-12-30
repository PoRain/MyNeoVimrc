require('toggleterm').setup({
    open_mapping = '<leader>tt',
    insert_mappings = false,
    terminal_mappings = true,
    direction = 'horizontal',
    -- 每次打开时根据当前编辑器尺寸重新计算。
    persist_size = false,
    size = function(term)
        if term.direction == 'vertical' then
            return math.max(1, math.floor(vim.o.columns * 0.4))
        end
        return math.max(1, math.floor(vim.o.lines * 0.3))
    end,
    shade_terminals = false,
    float_opts = {
        border = 'rounded',
        winblend = 0,
        width = function() return math.floor(vim.o.columns * 0.8) end,
        height = function() return math.floor(vim.o.lines * 0.7) end,
    },
})

vim.keymap.set('n', '<leader>ts', '<Cmd>TermSelect<CR>', { desc = '选择终端' })

local floating
vim.keymap.set('n', '<leader>tT', function()
    if not floating then
        floating = require('toggleterm.terminal').Terminal:new({
            direction = 'float',
            display_name = '浮动终端',
            on_exit = function() floating = nil end,
        })
    end
    floating:toggle()
end, { desc = '切换浮动终端' })
