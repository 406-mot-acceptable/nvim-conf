-- Editor plugins configuration
-- Telescope (fuzzy finder) and Neo-tree (file explorer)
return {
  -- Telescope configuration
  {
    "nvim-telescope/telescope.nvim",
    opts = {
      defaults = {
        layout_strategy = "horizontal",
        layout_config = {
          prompt_position = "top",
          horizontal = {
            width = 0.9,
            height = 0.9,
            preview_width = 0.6,
          },
        },
        sorting_strategy = "ascending",
        winblend = 0,
        prompt_prefix = "  ",
        selection_caret = " ",
      },
    },
  },

  -- Neo-tree configuration (file explorer)
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = {
          visible = true, -- Show hidden files
          hide_dotfiles = false,
          hide_gitignored = false,
        },
        follow_current_file = {
          enabled = true, -- Focus current file in tree
        },
      },
      window = {
        width = 30,
        mappings = {
          ["<space>"] = "none", -- Disable space in neo-tree (conflicts with leader)
        },
      },
    },
  },

  -- Git integration with Lazygit
  -- LazyVim already includes lazygit integration, just add some nice defaults
  {
    "kdheepak/lazygit.nvim",
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    -- Custom keybind to open lazygit
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
    },
  },
}
