-- ~/.config/nvim/lua/lsp.lua

-- Mason (только чтобы ставить бинарники)
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "gopls" },
})

-- Capabilities для nvim-cmp
local caps = require("cmp_nvim_lsp").default_capabilities()

-- Новый API Neovim 0.11: описываем конфиг сервера
vim.lsp.config("gopls", {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gowork" }, -- убрал gotmpl, чтобы не было warning unknown filetype
  root_markers = { "go.work", "go.mod", ".git" },
  capabilities = caps,
  settings = {
    gopls = {
      gofumpt = true,
      staticcheck = true,
    },
  },
})

-- Новый API Neovim 0.11: включаем сервер (авто-attach по filetypes/root)
vim.lsp.enable("gopls")

-- Сделаем omnifunc всегда от LSP (если хочешь C-x C-o как fallback)
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    vim.bo[args.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
  end,
})

-- ============ Completion: nvim-cmp + LuaSnip ============
local cmp = require("cmp")
local types = require("cmp.types")
local luasnip = require("luasnip")

require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
  completion = {
    autocomplete = { types.cmp.TriggerEvent.TextChanged },
    keyword_length = 1,
  },
  snippet = {
    expand = function(args) luasnip.lsp_expand(args.body) end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<M-Space>"] = cmp.mapping.complete(),
    ["<C-x><C-o>"] = cmp.mapping.complete(),
    ["<C-e>"] = cmp.mapping.abort(),

    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { "i", "s" }),

    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  }),
  sources = {
    { name = "nvim_lsp" },
    { name = "luasnip" },
    { name = "path" },
    { name = "buffer" },
  },
})
