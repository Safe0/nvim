return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  config = function()
    local ts_repeat = require("nvim-treesitter.textobjects.repeatable_move")

    -- Activate textobjects (no keymaps here on purpose)
    require("nvim-treesitter.configs").setup({
      textobjects = {
        move = {
          enable = true,
          set_jumps = true,
        },
      },
    })

----------------------------------------------------------------------
-- 1. ; and , become the global repeat system
----------------------------------------------------------------------
vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat.repeat_last_move_next)
vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat.repeat_last_move_previous)

----------------------------------------------------------------------
-- 2. Rebind builtin f / F / t / T (MANDATORY)
----------------------------------------------------------------------
vim.keymap.set({ "n", "x", "o" }, "f", ts_repeat.builtin_f_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "F", ts_repeat.builtin_F_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "t", ts_repeat.builtin_t_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "T", ts_repeat.builtin_T_expr, { expr = true })

----------------------------------------------------------------------
-- 3. Same-indent movement (repeatable)
----------------------------------------------------------------------
local function next_same_indent()
  local indent = vim.fn.indent(".")
  vim.fn.search("^\\s\\{" .. indent .. "\\}\\S", "W")
end

local function prev_same_indent()
  local indent = vim.fn.indent(".")
  vim.fn.search("^\\s\\{" .. indent .. "\\}\\S", "bW")
end

vim.keymap.set(
  "n",
  "]i",
  ts_repeat.make_repeatable_move_pair(
    next_same_indent,
    prev_same_indent
  ),
  { silent = true, desc = "Next line with same indent" }
)

vim.keymap.set(
  "n",
  "[i",
  ts_repeat.make_repeatable_move_pair(
    prev_same_indent,
    next_same_indent
  ),
  { silent = true, desc = "Previous line with same indent" }
)
  end,
}

