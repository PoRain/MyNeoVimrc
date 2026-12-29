vim.diagnostic.config({
    virtual_text = { prefix = '●', severity = { min = vim.diagnostic.severity.WARN } },
    severity_sort = true,
    float = { border = 'rounded', source = 'if_many' },
})

vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = '查看诊断' })

local function switch_header(client, bufnr)
    local params = vim.lsp.util.make_text_document_params(bufnr)
    client:request('textDocument/switchSourceHeader', params, function(err, uri)
        if err then return vim.notify(err.message, vim.log.levels.ERROR) end
        if not uri or uri == '' then return vim.notify('未找到对应的头文件或源文件') end
        if vim.api.nvim_get_current_buf() == bufnr then
            vim.cmd.edit({ args = { vim.uri_to_fname(uri) } })
        end
    end, bufnr)
end

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true }),
    callback = function(ev)
        local function lmap(key, action, desc)
            vim.keymap.set('n', '<leader>' .. key, action, { buffer = ev.buf, desc = desc })
        end
        local buf = vim.lsp.buf
        lmap('gd', buf.definition, '跳转到定义')
        lmap('gD', buf.declaration, '跳转到声明')
        lmap('gr', buf.references, '查找引用')
        lmap('gi', buf.implementation, '查找实现')
        lmap('gk', buf.hover, '悬浮文档')
        lmap('gK', buf.signature_help, '函数签名')
        lmap('rn', buf.rename, '符号重命名')
        lmap('ca', buf.code_action, '代码操作')
        lmap('cf', function() buf.format({ async = true }) end, '格式化文件')

        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client or client.name ~= 'clangd' then return end
        lmap('ch', function()
            switch_header(client, ev.buf)
        end, '切换头文件与源文件')
    end,
})

vim.lsp.enable('clangd')
