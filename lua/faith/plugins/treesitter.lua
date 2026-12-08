return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- tree-sitter-cli defaults to MSVC on Windows. This setup uses the
      -- MSYS2 UCRT64 toolchain instead of requiring Visual Studio Build Tools.
      if vim.fn.has("win32") == 1 then
        vim.env.CC = "gcc"
      end

      local parsers = {
        "javascript",
        "typescript",
        "lua",
        "vim",
        "vimdoc",
        "query",
        "markdown",
        "markdown_inline",
        "json",
        "tsx",
      }

      local treesitter = require("nvim-treesitter")
      treesitter.install(parsers)

      local configured_parsers = {}
      for _, parser in ipairs(parsers) do
        configured_parsers[parser] = true
      end

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local parser = vim.treesitter.language.get_lang(args.match)
          if not parser or not configured_parsers[parser] then
            return
          end

          if pcall(vim.treesitter.start, args.buf, parser) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
