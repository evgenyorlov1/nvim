-- neotree mappings
vim.keymap.set("n", "<leader>e", "<Cmd>Neotree toggle<CR>", {
  desc = "Toggle Neo-tree",
  noremap = true,
  silent = true,
})
vim.keymap.set("n", "<leader>f", "<Cmd>Neotree focus<CR>", {
  desc = "Focus Neo-tree",
  noremap = true,
  silent = true,
})

-- fzf mappings
local fzf = require("fzf-lua")
vim.keymap.set("n", "<leader><leader>", fzf.files)
vim.keymap.set("n", "<leader>/", fzf.live_grep)

-- lsp mappings
local opts = { noremap = true, silent = true }
vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
vim.keymap.set("n", "gb", "<C-o>", opts)
vim.keymap.set("n", "<Leader>fo", ":lua vim.lsp.buf.format()<CR>", opts)

-- neovim mappings
vim.keymap.set("n", "<leader>r", function()
  vim.cmd("wa")
  vim.cmd("restart")
end, { desc = "Restart Neovim" })
vim.keymap.set("n", "<leader>q", function()
  vim.cmd("wa")
  vim.cmd("q")
end, { desc = "Exit Neovim" })