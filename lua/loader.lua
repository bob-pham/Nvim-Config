-- Minimal lazy loading on top of vim.pack
local M = {}
local loaded = {}

-- Make plugins available, in the order given
function M.load(...)
  for _, name in ipairs { ... } do
    if not loaded[name] then
      loaded[name] = true

      -- During init.lua, `packadd!` leaves sourcing `plugin/` files to Neovim's own startup
      local starting = vim.v.vim_did_init == 0
      vim.cmd.packadd { name, bang = starting }

      -- `:packadd` does not source `after/plugin/` once startup is over
      if not starting then
        local path = vim.fn.stdpath 'data' .. '/site/pack/core/opt/' .. name
        for _, file in ipairs(vim.fn.glob(path .. '/after/plugin/**/*.{vim,lua}', false, true)) do
          vim.cmd.source(vim.fn.fnameescape(file))
        end
      end
    end
  end
end

-- Run `setup` once, the first time one of `events` fires
function M.on_event(events, setup)
  local group = vim.api.nvim_create_augroup('lazy-load-' .. tostring(setup), { clear = true })

  vim.api.nvim_create_autocmd(events, {
    group = group,
    nested = true,
    callback = function(args)
      vim.api.nvim_del_augroup_by_id(group)

      local seen = {}
      for _, autocmd in ipairs(vim.api.nvim_get_autocmds { event = args.event }) do
        seen[autocmd.group or ''] = true
      end

      setup()

      -- Replay the event for autocmds the plugin only just registered
      local replayed = {}
      for _, autocmd in ipairs(vim.api.nvim_get_autocmds { event = args.event }) do
        local new = autocmd.group
        if new and not seen[new] and not replayed[new] then
          replayed[new] = true
          vim.api.nvim_exec_autocmds(args.event, { group = new, buffer = args.buf, modeline = false })
        end
      end
    end,
  })
end

-- Run `setup` the first time one of the user commands `names` is used
function M.on_cmd(names, setup)
  for _, name in ipairs(names) do
    vim.api.nvim_create_user_command(name, function(cmd)
      for _, stub in ipairs(names) do
        vim.api.nvim_del_user_command(stub)
      end
      setup()
      vim.cmd { cmd = name, args = cmd.fargs, bang = cmd.bang, mods = cmd.smods }
    end, { nargs = '*', bang = true })
  end
end

return M
