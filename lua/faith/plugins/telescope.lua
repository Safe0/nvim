  -- plugins/telescope.lua
  return {
    "nvim-telescope/telescope.nvim",
    branch = "master",

    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
      },
    },

    config = function()
      local telescope = require("telescope")

      telescope.setup({
        defaults = {
          path_display = function(_, path)
            return (path:gsub("\\", "/"))
          end,

          vimgrep_arguments = {
            "rg",
            "--color=never",
            "--no-heading",
            "--with-filename",
            "--line-number",
            "--column",
            "--smart-case",
            "--path-separator",
            "/",
          },
        },

        pickers = {
          find_files = {
            find_command = {
              "fd",
              "--type",
              "f",
              "--strip-cwd-prefix",
              "--path-separator",
              "/",
            },
          },
        },
      })

      pcall(telescope.load_extension, "fzf")
    end,
  }
