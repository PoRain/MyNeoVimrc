-- Leader = 空格 · za 切换分区 · zR 全部展开 · zM 全部折叠
local map = vim.keymap.set

-- LSP 和插件映射仅作索引，修改绑定时请同步更新注释。n 普通模式，v 可视及选择模式。
-- 01. 窗口管理 {{{
map('n', '<C-Left>', ':vertical resize -2<CR>', { desc = '减小窗口宽度' })
map('n', '<C-Right>', ':vertical resize +2<CR>', { desc = '增加窗口宽度' })
map('n', '<C-Down>', ':resize +2<CR>', { desc = '增加窗口高度' })
map('n', '<C-Up>', ':resize -2<CR>', { desc = '减小窗口高度' })
-- }}}

-- 02. 终端 {{{
-- lua/plugins/toggleterm.lua
-- n/t  <leader>tt   打开或隐藏终端（终端模式仅限 ToggleTerm）
-- n    <leader>ts   选择终端
-- n    <leader>tT   切换浮动终端
map('t', '<Esc>', '<C-\\><C-n>', { desc = '退出终端输入模式' })
for _, dir in ipairs({ 'h', 'j', 'k', 'l' }) do
    map('t', '<C-w>' .. dir, '<C-\\><C-n><C-w>' .. dir, { desc = '切换窗口 ' .. dir })
end
-- }}}

-- 03. 编辑与替换 {{{
map({ 'x', 'n' }, '<leader>r', ':s///g<Left><Left><Left>', { desc = '替换当前行或选区所在行' })
map('n', '<leader>R', [[:%s/\<<C-r><C-w>\>//gc<Left><Left><Left>]], { desc = '全局替换当前单词' })
-- }}}

-- 04. 缓冲区 · Bufferline {{{
-- lua/plugins/bufferline.lua
-- n  <A-h>        上一个缓冲区
-- n  <A-l>        下一个缓冲区
-- n  <A-k>        移动到上一个位置
-- n  <A-j>        移动到下一个位置
-- n  <A-q>        关闭当前缓冲区
-- }}}

-- 05. 文件树 · NvimTree {{{
-- lua/plugins/tree.lua
-- n  <leader>to   开关文件树
-- n  <leader>tf   定位当前文件
-- }}}

-- 06. 模糊搜索 · FZF {{{
-- lua/plugins/fzf.lua
-- n  <leader>ff   查找文件
-- n  <leader>fg   全局搜索
-- n  <leader>fb   查找缓冲区
-- n  <leader>fh   搜索帮助
-- n  <leader>fw   搜索光标下的单词
-- v  <leader>fw   搜索选中文本
-- n  <leader>fk   搜索快捷键
-- }}}

-- 07. Git {{{
-- lua/plugins/gitsigns.lua
-- n  <leader>gb   当前行 Git Blame
-- }}}

-- 08. 语言服务器 · LSP {{{
-- lua/plugins/fzf.lua
-- n  <leader>ds   文件符号
-- n  <leader>ws   工作区符号

-- lua/config/lsp.lua
-- n  <leader>gd   跳转到定义
-- n  <leader>gD   跳转到声明
-- n  <leader>gr   查找引用
-- n  <leader>gi   查找实现
-- n  <leader>gk   悬浮文档
-- n  <leader>gK   函数签名
-- n  <leader>rn   符号重命名
-- n  <leader>ca   代码操作
-- n  <leader>cf   格式化文件
-- n  <leader>ch   切换头文件与源文件
-- }}}

-- 09. 诊断 {{{
-- lua/config/lsp.lua
-- n  <leader>e    查看诊断
-- lua/plugins/fzf.lua
-- n  <leader>ld   工作区诊断
-- }}}

-- 10. 十六进制编辑 · HexEdit {{{
-- lua/plugins/hexedit.lua
-- n  <leader>hv   打开 Hex 预览
-- n  <leader>hn   Hex 下一页
-- n  <leader>hp   Hex 上一页
-- }}}

-- vim: foldmethod=marker foldlevel=0
