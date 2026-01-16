local bindings = require('consts.bindings')

return {
  'romgrk/barbar.nvim',
  dependencies = {
    'lewis6991/gitsigns.nvim', -- OPTIONAL: for git status
    'nvim-tree/nvim-web-devicons', -- OPTIONAL: for file icons
  },
  init = function()
    vim.g.barbar_auto_setup = false
    vim.keymap.set('n', bindings.barbarBufferPrevious, ':BufferPrevious<CR>')
    vim.keymap.set('n', bindings.barbarBufferNext, ':BufferNext<CR>')
    vim.keymap.set('n', bindings.barbarBufferMovePrevious, ':BufferMovePrevious<CR>')
    vim.keymap.set('n', bindings.barbarBufferMoveNext, ':BufferMoveNext<CR>')
    vim.keymap.set('n', bindings.barbarBufferGoto1, ':BufferGoto 1<CR>')
    vim.keymap.set('n', bindings.barbarBufferGoto2, ':BufferGoto 2<CR>')
    vim.keymap.set('n', bindings.barbarBufferGoto3, ':BufferGoto 3<CR>')
    vim.keymap.set('n', bindings.barbarBufferGoto4, ':BufferGoto 4<CR>')
    vim.keymap.set('n', bindings.barbarBufferGoto5, ':BufferGoto 5<CR>')
    vim.keymap.set('n', bindings.barbarBufferGoto6, ':BufferGoto 6<CR>')
    vim.keymap.set('n', bindings.barbarBufferGoto7, ':BufferGoto 7<CR>')
    vim.keymap.set('n', bindings.barbarBufferClose, ':BufferClose<CR>')
    vim.keymap.set('n', bindings.barbarBufferCloseForce, ':BufferClose!<CR>')
  end,
  opts = {
    -- lazy.nvim will automatically call setup for you. put your options here, anything missing will use the default:
    -- animation = true,
    -- insert_at_start = true,
    -- …etc.
  },
  version = '^1.0.0', -- optional: only update when a new 1.x version is released
}

