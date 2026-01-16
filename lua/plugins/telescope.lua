return {
  'nvim-telescope/telescope.nvim', tag = 'v0.2.0',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'BurntSushi/ripgrep'
  },
  config = function()
    local telescope = require("telescope")
    telescope.setup({
      defaults = {
        cwd = vim.fn.getcwd(),
      }
    })

    local builtin = require('telescope.builtin')
    vim.keymap.set('n', '<leader>ff', function ()
      builtin.find_files()
    end , { desc = 'Find Files' })
    vim.keymap.set('n', '<leader>fg', function ()
      builtin.live_grep()
    end, { desc = 'Search Text' })
    vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Find Buffers' })
  end
}
