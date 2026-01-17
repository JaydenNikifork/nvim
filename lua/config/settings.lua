vim.cmd("colorscheme tokyonight-night")

vim.keymap.set("n", "<leader>w", vim.diagnostic.open_float)
vim.api.nvim_set_keymap("t", "<Esc>", "<C-\\><C-n>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>t", function () vim.cmd(":terminal") end)
vim.keymap.set("n", "<leader>/", "<cmd>lua require('Comment.api').toggle.linewise.current()<CR>")
vim.keymap.set("v", "<leader>/", "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>")
vim.keymap.set('n', '<leader>i', vim.lsp.buf.hover, { desc = "Show hover info" })
vim.keymap.set('n', '<leader>gd', vim.lsp.buf.definition)
vim.keymap.set('n', '<leader>gD', vim.lsp.buf.declaration)
vim.keymap.set('n', '<leader>gi', vim.lsp.buf.implementation)


vim.fn.sign_define("DiagnosticSignError", { text = "", texthl = "DiagnosticError" })
vim.fn.sign_define("DiagnosticSignWarn",  { text = "", texthl = "DiagnosticWarn" })
vim.fn.sign_define("DiagnosticSignHint",  { text = "", texthl = "DiagnosticHint" })
vim.fn.sign_define("DiagnosticSignInfo",  { text = "", texthl = "DiagnosticInfo" })

vim.opt.signcolumn = "no"
