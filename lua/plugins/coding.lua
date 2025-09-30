-- LSP and coding configuration
-- Configures language servers for: Lua, Bash, Rust, Go, C, Python, HTML/CSS/JS
return {
  -- Configure nvim-lspconfig with language servers
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Lua (for neovim config and LÖVE2D game development)
        lua_ls = {
          settings = {
            Lua = {
              workspace = {
                checkThirdParty = false,
              },
              telemetry = {
                enable = false,
              },
              diagnostics = {
                globals = { "vim", "love" }, -- Add 'love' for LÖVE2D
              },
            },
          },
        },

        -- Bash/Shell scripting
        bashls = {},

        -- Rust
        rust_analyzer = {
          settings = {
            ["rust-analyzer"] = {
              cargo = {
                allFeatures = true,
              },
              checkOnSave = {
                command = "clippy",
              },
            },
          },
        },

        -- Go
        gopls = {
          settings = {
            gopls = {
              analyses = {
                unusedparams = true,
              },
              staticcheck = true,
            },
          },
        },

        -- C/C++
        clangd = {
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
          },
        },

        -- Python
        pyright = {
          settings = {
            python = {
              analysis = {
                typeCheckingMode = "basic",
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
              },
            },
          },
        },

        -- HTML
        html = {},

        -- CSS
        cssls = {},

        -- JavaScript/TypeScript
        ts_ls = {},

        -- JSON
        jsonls = {},
      },
    },
  },

  -- Configure Treesitter parsers for all your languages
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash",
        "c",
        "css",
        "go",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "rust",
        "typescript",
        "vim",
        "yaml",
      },
      highlight = {
        enable = true,
      },
      indent = {
        enable = true,
      },
    },
  },

  -- Configure Mason to auto-install language servers and tools
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        -- Language servers
        "lua-language-server",
        "bash-language-server",
        "rust-analyzer",
        "gopls",
        "clangd",
        "pyright",
        "html-lsp",
        "css-lsp",
        "typescript-language-server",
        "json-lsp",

        -- Formatters
        "stylua",
        "shfmt",
        "black",
        "prettier",

        -- Linters
        "shellcheck",
        "flake8",
      },
    },
  },
}
