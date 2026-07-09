vim.lsp.enable({
  'lua_ls',
  'html',
  'cssls',
  'ts_ls',
  'pyright'
})

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { 'vim' } },
      telemetry = { enable = false },
    }
  }
})

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, {autotrigger = true})
    end
  end
})
vim.opt.complete:append('o')
vim.opt.completeopt = { 'menuone', 'noselect' }
