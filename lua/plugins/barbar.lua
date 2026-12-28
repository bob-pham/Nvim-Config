-- gitsigns (git status) and devicons (file icons) are optional integrations
require('loader').load('gitsigns.nvim', 'nvim-web-devicons', 'barbar.nvim')

vim.g.barbar_auto_setup = false
require('barbar').setup {
  -- put your options here, anything missing will use the default:
  -- animation = true,
  -- insert_at_start = true,
  -- …etc.
}
