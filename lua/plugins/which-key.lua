-- Useful plugin to show you pending keybinds.
require('loader').on_event('VimEnter', function()
  require('loader').load 'which-key.nvim'
  require('which-key').setup()

  -- Document existing key chains
  require('which-key').add {
    { '<leader>c', group = '[C]ode' },
    { '<leader>d', group = '[D]ocument' },
    { '<leader>r', group = '[R]ename' },
    { '<leader>s', group = '[S]earch' },
    { '<leader>w', group = '[W]orkspace' },
    { '<leader>t', group = '[T]oggle' },
    { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
  }
end)
