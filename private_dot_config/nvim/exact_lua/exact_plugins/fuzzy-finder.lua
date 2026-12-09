return {
  {
    "alexpasmantier/tv.nvim",
    config = function()
      local h = require("tv").handlers

      require("tv").setup({
        -- global window appearance (can be overridden per channel)
        window = {
          width = 0.95, -- 80% of editor width
          height = 0.95, -- 80% of editor height
          border = "rounded",
          title = " tv.nvim ",
          title_pos = "center",
        },
        -- per-channel configurations
        channels = {
          -- `files`: fuzzy find files in your project
          files = {
            keybinding = "<leader>ff", -- Launch the files channel
            -- what happens when you press a key
            handlers = {
              ["<CR>"] = h.open_as_files, -- default: open selected files
              ["<C-q>"] = h.send_to_quickfix, -- send to quickfix list
              -- ["<C-s>"] = h.open_in_split, -- open in horizontal split
              -- ["<C-v>"] = h.open_in_vsplit, -- open in vertical split
              ["<C-y>"] = h.copy_to_clipboard, -- copy paths to clipboard
            },
          },
          -- `text`: ripgrep search through file contents
          text = {
            keybinding = "<leader>fg",
            handlers = {
              ["<CR>"] = h.open_at_line, -- Jump to line:col in file
              ["<C-q>"] = h.send_to_quickfix, -- Send matches to quickfix
              -- ["<C-s>"] = h.open_in_split, -- Open in horizontal split
              -- ["<C-v>"] = h.open_in_vsplit, -- Open in vertical split
              ["<C-y>"] = h.copy_to_clipboard, -- Copy matches to clipboard
            },
          },
        },
      })
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    tag = "v0.2.2",
    enabled = false,
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
      vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
      vim.keymap.set("n", "<leader>fb", builtin.buffers, {})
      vim.keymap.set("n", "<leader>fh", builtin.help_tags, {})
      local actions = require("telescope.actions")
      require("telescope").setup({
        defaults = {
          vimgrep_arguments = {
            "rg",
            "--hidden",
            "--no-heading",
            "--no-ignore",
            "--with-filename",
            "--line-number",
            "--column",
            "--smart-case",
            "--glob=!**/.git/*",
            "--glob=!**/.venv/*",
            "--glob=!**/.mypy_cache/*",
            "--glob=!**/.pytest_cache/*",
            "--glob=!**/.next/*",
            "--glob=!**/__pycache__/*",
            "--glob=!**/node_modules/*",
            "--glob=!**/dist/*",
            "--glob=!**/bin/*",
            "--glob=!**/build/*",
            "--glob=!**/out/*",
            "--glob=!**/globalStorage/*",
            "--glob=!**/workspaceStorage/*",
            "--glob=!**/History/*",
            "--glob=!**/.DS_Store",
          },
          mappings = {
            i = {
              ["<Esc>"] = { actions.close, type = "action", opts = { nowait = true, silent = true } },
            },
          },
        },
        pickers = {
          find_files = {
            hidden = false,
            find_command = {
              "rg",
              "--files",
              "--hidden",
              "--no-ignore",
              "--glob=!**/.git/*",
              "--glob=!**/.venv/*",
              "--glob=!**/.mypy_cache/*",
              "--glob=!**/.pytest_cache/*",
              "--glob=!**/.next/*",
              "--glob=!**/__pycache__/*",
              "--glob=!**/node_modules/*",
              "--glob=!**/dist/*",
              "--glob=!**/bin/*",
              "--glob=!**/build/*",
              "--glob=!**/out/*",
              "--glob=!**/globalStorage/*",
              "--glob=!**/workspaceStorage/*",
              "--glob=!**/History/*",
              "--glob=!**/.DS_Store",
            },
          },
        },
      })
    end,
  },
}
