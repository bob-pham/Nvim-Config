-- Plugin list and install/update hooks, using the built-in `vim.pack` (Neovim 0.12+)
--
--  Check plugin status:  :lua vim.pack.update(nil, { offline = true })
--  Update plugins:       :lua vim.pack.update()   then `:w` to confirm, `:q` to cancel
--  Remove a plugin:      delete it below, restart, then :lua vim.pack.del { 'name' }
--
-- Nothing is loaded here; each file in lua/plugins/ decides when to load its plugin.

local function gh(repo)
  return 'https://github.com/' .. repo
end

-- Build steps, run after a plugin is installed or updated
local builds = {
  ['telescope-fzf-native.nvim'] = function(path)
    if vim.fn.executable 'make' == 1 then
      vim.system({ 'make' }, { cwd = path }):wait()
    end
  end,
  ['LuaSnip'] = function(path)
    -- Needed for regex support in snippets
    if vim.fn.has 'win32' == 0 and vim.fn.executable 'make' == 1 then
      vim.system({ 'make', 'install_jsregexp' }, { cwd = path }):wait()
    end
  end,
  ['nvim-treesitter'] = function(_, kind)
    if kind == 'update' then
      require('loader').load 'nvim-treesitter'
      require('nvim-treesitter').update()
    end
  end,
  ['leetcode.nvim'] = function()
    require('loader').load 'nvim-treesitter'
    require('nvim-treesitter').install { 'html' }
  end,
}

-- On first install, builds wait until every plugin is on disk
local queued, installing = {}, true

-- Must be defined before `vim.pack.add()` so it sees first-time installs
vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('pack-build', { clear = true }),
  callback = function(ev)
    local name, kind, path = ev.data.spec.name, ev.data.kind, ev.data.path
    if builds[name] and (kind == 'install' or kind == 'update') then
      local function build()
        builds[name](path, kind)
      end
      if installing then
        table.insert(queued, build)
      else
        vim.schedule(build)
      end
    end
  end,
})

vim.pack.add({
  -- lsp and package managers
  gh 'neovim/nvim-lspconfig',
  gh 'williamboman/mason.nvim',
  gh 'williamboman/mason-lspconfig.nvim',
  gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
  gh 'j-hui/fidget.nvim',
  gh 'folke/neodev.nvim',
  { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' },

  -- git
  gh 'lewis6991/gitsigns.nvim',
  gh 'kdheepak/lazygit.nvim',

  -- utility
  { src = gh 'romgrk/barbar.nvim', version = vim.version.range '^1.0.0' },
  gh 'nvim-tree/nvim-tree.lua',
  { src = gh 'nvim-telescope/telescope.nvim', version = 'master' },
  gh 'nvim-telescope/telescope-fzf-native.nvim',
  gh 'nvim-telescope/telescope-ui-select.nvim',
  { src = gh 'ThePrimeagen/harpoon', version = 'harpoon2' },
  'https://codeberg.org/andyg/leap.nvim',
  gh 'tpope/vim-repeat',

  -- terminal
  gh 'voldikss/vim-floaterm',
  gh 'christoomey/vim-tmux-navigator',

  -- themes
  gh 'folke/tokyonight.nvim',
  { src = gh 'catppuccin/nvim', name = 'catppuccin' },
  gh 'navarasu/onedark.nvim',
  gh 'goolord/alpha-nvim',

  -- fun
  gh 'kawre/leetcode.nvim',

  -- editors
  gh 'numToStr/Comment.nvim',
  gh 'stevearc/conform.nvim',
  gh 'mfussenegger/nvim-dap',
  gh 'rcarriga/nvim-dap-ui',
  gh 'jay-babu/mason-nvim-dap.nvim',
  gh 'leoluz/nvim-dap-go',
  gh 'lukas-reineke/indent-blankline.nvim',
  gh 'mfussenegger/nvim-lint',
  gh 'windwp/nvim-autopairs',
  gh 'windwp/nvim-ts-autotag',
  gh 'echasnovski/mini.nvim',
  { src = gh 'danymat/neogen', version = vim.version.range '*' },
  gh 'hrsh7th/nvim-cmp',
  gh 'L3MON4D3/LuaSnip',
  gh 'saadparwaiz1/cmp_luasnip',
  gh 'hrsh7th/cmp-nvim-lsp',
  gh 'hrsh7th/cmp-path',
  gh 'folke/todo-comments.nvim',
  gh 'tpope/vim-sleuth',
  gh 'lervag/vimtex',
  gh 'folke/which-key.nvim',
  { src = gh 'kevinhwang91/nvim-ufo', version = vim.version.range '*' },
  gh 'stevearc/overseer.nvim',

  -- libraries
  gh 'nvim-lua/plenary.nvim',
  gh 'RchrdAriza/nvim-web-devicons',
  gh 'MunifTanjim/nui.nvim',
  gh 'nvim-neotest/nvim-nio',
  gh 'stevearc/dressing.nvim',
  gh 'kevinhwang91/promise-async',
}, { load = function() end })

installing = false
for _, build in ipairs(queued) do
  build()
end
