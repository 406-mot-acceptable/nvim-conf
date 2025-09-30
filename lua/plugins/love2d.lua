-- LÖVE2D game development support
-- Adds keybinds and configuration for running LÖVE games
return {
  -- Add a plugin spec that registers keybinds for running LÖVE games
  {
    "nvim-lua/plenary.nvim", -- Dependency for most neovim plugins
    keys = {
      -- F5 to run LÖVE game from current directory
      {
        "<F5>",
        function()
          -- Save all buffers before running
          vim.cmd("wa")
          -- Run love in the current working directory
          vim.cmd("!love .")
        end,
        desc = "Run LÖVE game",
      },
      -- Leader + r to run LÖVE game in a terminal split
      {
        "<leader>rl",
        function()
          vim.cmd("wa")
          -- Open a terminal split and run love
          vim.cmd("split | terminal love .")
        end,
        desc = "Run LÖVE in terminal",
      },
    },
  },

  -- Optional: Add LÖVE2D snippets/completions
  -- This helps with autocomplete for LÖVE API
  {
    "hrsh7th/nvim-cmp",
    optional = true,
    opts = function(_, opts)
      -- Add any custom completion sources for LÖVE if needed
      -- For now, lua_ls with 'love' in globals (see coding.lua) provides good support
    end,
  },
}
