return {
  'neovim/nvim-lspconfig',
  dependencies = {
    'saghen/blink.cmp',
    "mason-org/mason.nvim",
  },
  config = function()
    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
      callback = function(event)
        local map = function(keys, func, desc, mode)
          mode = mode or 'n'
          vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
        end

        map('gD', vim.lsp.buf.declaration, 'Go to [D]eclaration')
        map('gd', vim.lsp.buf.definition, 'Go to [D]efinition')
        map('gy', vim.lsp.buf.type_definition, 'Go to T[y]pe definition')
      end
    })

    local capabilities = require('blink.cmp').get_lsp_capabilities()

    local servers = {
      -- add servers here
      ['lua-language-server'] = {}, -- Lua language server
      vtsls = {},
      gopls = {}
    }

    local ensure_installed = vim.tbl_keys(servers or {})
    vim.list_extend(ensure_installed, {
      'stylua', -- Lua code formatter
    })

    -- install all servers with Mason.nvim if not installed
    local mr = require('mason-registry')
    mr.refresh(function()
      for _, name in ipairs(ensure_installed) do
        local p_exists = mr.has_package(name)
        if p_exists then
          local p = mr.get_package(name)
          if not p:is_installed() then
            p:install(nil, nil)
          end
        end
      end
    end)

    for name, server in pairs(servers) do
      server.capabilities = vim.tbl_deep_extend(
        'force',
        {},
        capabilities,
        server.capabilities or {}
      )
      vim.lsp.config(name, server)
      vim.lsp.enable(name)
    end

    -- Special Lua Config, as recommended by neovim lsp docs
    vim.lsp.config('lua_ls', {
      on_init = function(client)
        if client.workspace_folders then
          local path = client.workspace_folders[1].name
          if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
        end

        client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
          runtime = {
            version = 'LuaJIT',
            path = { 'lua/?.lua', 'lua/?/init.lua' },
          },
          workspace = {
            checkThirdParty = false,
            library = {
              vim.env.VIMRUNTIME,
              '${3rd}/luv/library'
            },
          },
        })
      end,
      settings = {
        Lua = {},
      },
    })
    vim.lsp.enable('lua_ls')

  end
}
