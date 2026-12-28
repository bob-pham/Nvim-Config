-- Loaded just after startup, so it doesn't delay the first screen
vim.api.nvim_create_autocmd('VimEnter', {
  once = true,
  callback = vim.schedule_wrap(function()
    require('loader').load('nvim-treesitter', 'nvim-ts-autotag')

    local options = {
      auto_install = true,
      ensure_installed = {
        'lua',
        'vim',
        'go',
        'toml',
        'css',
        'tsx',
        'css',
        'html',
        'lua',
      },
      highlight = {
        enable = true,
        use_languagetree = true,
      },
      autotag = {
        enable = true,
        filetypes = {
          'html',
          'javascript',
          'typescript',
          'javascriptreact',
          'typescriptreact',
          'svelte',
          'vue',
          'tsx',
          'jsx',
          'rescript',
          'css',
          'lua',
          'xml',
          'php',
          'markdown',
        },
      },
      indent = { enable = true },
    }

    require('nvim-ts-autotag').setup(options)
  end),
})
