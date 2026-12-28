require('loader').load('plenary.nvim', 'nui.nvim', 'telescope.nvim', 'leetcode.nvim')

require('leetcode').setup {
  ---@type lc.storage
  storage = {
    home = vim.fn.expand(vim.fn.has 'mac' == 1 and '~/Documents/projects/leetcode' or '~/projects/leetcode'),
    cache = vim.fn.stdpath 'cache' .. '/leetcode',
    -- home = vim.fn.stdpath 'data' .. '/leetcode',
    -- cache = vim.fn.stdpath 'cache' .. '/leetcode',
  },
  ---@type boolean
  logging = false,

  ---@type lc.lang
  lang = 'python3',
}
