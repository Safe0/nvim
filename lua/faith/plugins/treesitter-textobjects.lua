return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  config = function()
    local ts_repeat = require("nvim-treesitter-textobjects.repeatable_move")

    require("nvim-treesitter-textobjects").setup({
      select = {
        lookahead = true,
      },
      move = {
        set_jumps = true,
      },
    })

    local function select_textobject(query)
      return function()
        require("nvim-treesitter-textobjects.select").select_textobject(query, "textobjects")
      end
    end

    vim.keymap.set({ "x", "o" }, "af", select_textobject("@statement.outer"))
    vim.keymap.set({ "x", "o" }, "if", select_textobject("@function.inner"))
    vim.keymap.set({ "x", "o" }, "ac", select_textobject("@class.outer"))
    vim.keymap.set({ "x", "o" }, "ic", select_textobject("@class.inner"))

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

local same_indent_move = ts_repeat.make_repeatable_move(function(opts)
  if opts.forward then
    next_same_indent()
  else
    prev_same_indent()
  end
end)

vim.keymap.set("n", "]i", function()
  same_indent_move({ forward = true })
end, { silent = true, desc = "Next line with same indent" })

vim.keymap.set("n", "[i", function()
  same_indent_move({ forward = false })
end, { silent = true, desc = "Previous line with same indent" })
  end,
}

