-- See `:h vim.keymap.set()`

-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- Navigate between windows with Alt + hjkl (all modes)
vim.keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
vim.keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
vim.keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
vim.keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
vim.keymap.set({ 'n' }, '<A-h>', '<C-w>h')
vim.keymap.set({ 'n' }, '<A-j>', '<C-w>j')
vim.keymap.set({ 'n' }, '<A-k>', '<C-w>k')
vim.keymap.set({ 'n' }, '<A-l>', '<C-w>l')

-- resize window
vim.keymap.set({ 'n' }, '<A-Up>', ':resize +2<CR>', { desc = 'Increase height' })
vim.keymap.set({ 'n' }, '<A-Down>', ':resize -2<CR>', { desc = 'Decrease height' })
vim.keymap.set({ 'n' }, '<A-Left>', ':vertical resize -2<CR>', { desc = 'Increase height' })
vim.keymap.set({ 'n' }, '<A-Right>', ':vertical resize +2<CR>', { desc = 'Increase height' })

-- set error info
vim.keymap.set({ 'n' }, 'ge', vim.diagnostic.open_float, { desc = 'Show diagnostic error message' })
