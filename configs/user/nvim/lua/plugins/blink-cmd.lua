return {
  {
    'saghen/blink.cmp',
    event = 'InsertEnter',
    version = '1.*',
    dependencies = {
      {
        'L3MON4D3/LuaSnip',
        build = (function()
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install jsregexp'
        end)(),
        dependencies = {
          {
            'rafamadriz/friendly-snippets',
            config = function()
              require('luasnip.loaders.from_vscode').lazy_load()
            end,
          },
        },
      },
    },

    opts = {
      keymap = {
        preset = 'none',

        ['<C-n>'] = { 'select_next', 'fallback' },
        ['<C-p>'] = { 'select_prev', 'fallback' },
        ['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
        ['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
        ['<Tab>'] = { 'select_and_accept', 'fallback' },

        ['<C-l>'] = {
          function()
            local luasnip = require('luasnip')
            if luasnip.expand_or_locally_jumpable() then
              luasnip.expand_or_jump()
              return true
            end
          end,
          'fallback',
        },

        ['<C-h>'] = {
          function()
            local luasnip = require('luasnip')
            if luasnip.locally_jumpable(-1) then
              luasnip.jump(-1)
              return true
            end
          end,
          'fallback',
        },
      },

      snippets = {
        preset = 'luasnip',
      },

      completion = {
        list = {
          selection = {
            preselect = true,
            auto_insert = false,
          },
        },
        documentation = {
          auto_show = true,
        },
      },

      sources = {
        default = { 'lsp', 'snippets', 'path' },
      },

      fuzzy = {
        implementation = 'prefer_rust_with_warning',
        sorts = { 'score', 'sort_text', 'label' },
      },
    },

    opts_extend = { 'sources.default' },
  },
}
