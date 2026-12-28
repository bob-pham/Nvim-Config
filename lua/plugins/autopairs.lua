-- autopairs
-- https://github.com/windwp/nvim-autopairs

-- Must be required after plugins.nvim-cmp, so cmp is loaded first on InsertEnter
require('loader').on_event('InsertEnter', function()
  require('loader').load 'nvim-autopairs'
  require('nvim-autopairs').setup {}
  -- If you want to automatically add `(` after selecting a function or method
  local cmp_autopairs = require 'nvim-autopairs.completion.cmp'
  local cmp = require 'cmp'
  cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
end)
