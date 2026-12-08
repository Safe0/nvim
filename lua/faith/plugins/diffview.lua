return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewFocusFiles", "DiffviewToggleFiles" },
  keys = {
    { "<leader>gR", "<cmd>DiffviewOpen HEAD^..HEAD<cr>", desc = "Review latest commit" },
  },
  opts = {
    use_icons = false,
  },
}
