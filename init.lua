-- Show standard line numbers
vim.opt.number = true

-- Optional: Show relative line numbers (distance from cursor)
-- Combined with 'number = true', this shows the exact line number on your current line
vim.opt.relativenumber = true

vim.g.mapleader = ' '

-- Install Telescope, Neo-tree, and their dependencies.
vim.pack.add({
  'https://github.com/nvim-lua/plenary.nvim',
  { src = 'https://github.com/nvim-telescope/telescope.nvim', version = 'v0.2.1' },
  'https://github.com/MunifTanjim/nui.nvim',
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = 'v3.x' },
})

require('telescope').setup({})

local telescope = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', telescope.find_files, { desc = 'Find files by name' })
vim.keymap.set('n', '<leader>fg', telescope.live_grep, { desc = 'Search text in files' })
vim.keymap.set('n', '<leader>fb', telescope.buffers, { desc = 'Switch buffers' })
vim.keymap.set('n', '<leader>fh', telescope.help_tags, { desc = 'Search Neovim help' })
vim.keymap.set('n', '<leader>fr', telescope.resume, { desc = 'Resume the last Telescope search' })

require('neo-tree').setup({
  default_component_configs = {
    icon = { folder_closed = '▸', folder_open = '▾', folder_empty = '▸', default = '·' },
  },
  filesystem = {
    follow_current_file = { enabled = true },
  },
})

vim.keymap.set('n', '<leader>e', '<cmd>Neotree filesystem toggle left<cr>', { desc = 'Toggle file tree' })
