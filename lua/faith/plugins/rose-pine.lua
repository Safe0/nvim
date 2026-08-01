return {
  "rose-pine/neovim",
  name = "rose-pine",
  lazy = false, -- charge au démarrage
  priority = 1000, -- charge avant les autres pour éviter les effets visuels
  opts = {
    disable_background = true,   -- <-- transparence native
    disable_float_background = true,
    disable_italics = false,
  },
  config = function(_, opts)
    require("rose-pine").setup(opts)
    vim.cmd("colorscheme rose-pine")

    -- (optionnel) touche finale : transparence manuelle si besoin
    local highlights = {
      "Normal", "NormalNC", "NormalFloat",
      "FloatBorder", "SignColumn", "VertSplit"
    }

    for _, group in ipairs(highlights) do
      vim.api.nvim_set_hl(0, group, { bg = "none" })
    end

    -- Amélioration visuelle
    vim.api.nvim_set_hl(0, "Visual", { bg = "#44475a", fg = "NONE" })
    vim.api.nvim_set_hl(0, "CursorColumn", { bg = "#3b3b4f" })
    vim.api.nvim_set_hl(0, "ColorColumn",  { bg = "#3b3b4f" })
end,
}

