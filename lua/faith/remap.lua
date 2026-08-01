vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- General
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set('i', 'jj', '<Esc>', { desc = 'Quit insert mode with jk' })

vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, {
  desc = "Show diagnostic under cursor",
})
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
vim.keymap.set("i", "<C-l>", "<Right>", { desc = "Move to right in insert mode"})

-- Git
vim.keymap.set("n", "<leader>gs", ":Git<CR>")
vim.keymap.set("n", "<leader>gp", ":Git push<CR>")
vim.keymap.set("n", "<leader>gl", ":Git pull<CR>")

-- Indent
vim.keymap.set("n", "]i", function()
  local indent = vim.fn.indent(".")
  vim.fn.search("^\\s\\{" .. indent .. "\\}\\S", "W")
end, { desc = "Next line with same indent" })

vim.keymap.set("n", "[i", function()
  local indent = vim.fn.indent(".")
  vim.fn.search("^\\s\\{" .. indent .. "\\}\\S", "bW")
end, { desc = "Previous line with same indent" })

-- Telescope
vim.keymap.set("n", "<leader>gd", "<cmd>Telescope lsp_definitions<CR>", { desc = "Go to definition (Telescope)" });
vim.keymap.set("n", "<leader>gr", "<cmd>Telescope lsp_references<CR>", { desc = "Go to references (Telescope)" });
vim.keymap.set("n", "<leader>gt", "<cmd>Telescope lsp_type_definitions<CR>", { desc = "Go to type definition (Telescope)" });

vim.keymap.set("n", "<leader>ff", function()
  require("telescope.builtin").find_files()
end, { desc = "Telescope find files" })

vim.keymap.set("n", "<C-p>", function()
  require("telescope.builtin").git_files()
end, { desc = "Telescope git files" })

vim.keymap.set("n", "<leader>ps", function()
  require("telescope.builtin").grep_string({
    search = vim.fn.input("Grep > "),
  })
end, { desc = "Telescope grep string" })

