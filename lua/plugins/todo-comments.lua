require('loader').on_event('VimEnter', function()
  require('loader').load('plenary.nvim', 'todo-comments.nvim')
  require('todo-comments').setup { signs = false }
end)
