# Neovim Configuration

A clean, well-documented Neovim config based on LazyVim, optimized for multi-language development.

## Features

- **Minimal and understandable** - Each plugin and setting is commented and organized
- **Multi-language support** - LSP configured for Lua, Bash, Rust, Go, C, Python, HTML/CSS/JS
- **LÖVE2D game development** - Special keybinds for running LÖVE games
- **Clean aesthetics** - Catppuccin Latte colorscheme (light theme with pastel colors)
- **Easy to replicate** - Install script included for quick setup on new machines

## Tech Stack Supported

- **Lua** (Neovim config + LÖVE2D game development)
- **Bash** (Shell scripting and automation)
- **Rust** (with rust-analyzer)
- **Go** (with gopls)
- **C** (with clangd)
- **Python** (with pyright)
- **HTML/CSS/JavaScript** (with respective LSPs)
- **JSON** (with jsonls)

## Installation

### Prerequisites (Arch Linux)

```bash
sudo pacman -S neovim ripgrep fd fzf lazygit git lua python gcc rust go love
```

### Quick Install

```bash
# Clone this repo
git clone YOUR_REPO_URL ~/.config/nvim

# Run install script
cd ~/.config/nvim
./install.sh

# Start neovim (plugins will auto-install)
nvim
```

### Manual Setup

1. Install dependencies (see Prerequisites)
2. Clone this repo to `~/.config/nvim`
3. Create undo directory: `mkdir -p ~/.vim/undodir`
4. Run `nvim` - Lazy.nvim will automatically install plugins
5. Wait for Mason to install language servers
6. Restart nvim

## Configuration Structure

```
~/.config/nvim/
├── init.lua                    # Entry point
├── lua/
│   ├── config/
│   │   ├── lazy.lua           # Plugin manager setup + LazyVim extras
│   │   ├── options.lua        # Editor settings (tabs, line numbers, etc.)
│   │   ├── keymaps.lua        # Custom keybindings
│   │   └── autocmds.lua       # Auto commands
│   └── plugins/
│       ├── colorscheme.lua    # Catppuccin theme configuration
│       ├── coding.lua         # LSP, Treesitter, Mason config
│       ├── editor.lua         # Telescope, Neo-tree, LazyGit
│       └── love2d.lua         # LÖVE game development keybinds
├── install.sh                 # Setup script for new machines
└── README.md                  # This file
```

## Key Bindings

Leader key is `Space`

### Essential

| Key | Mode | Action |
|-----|------|--------|
| `Space` | Normal | Leader key (wait for popup) |
| `<leader>sk` | Normal | Show all keybindings |
| `<Esc>` | Normal | Clear search highlight |
| `<C-s>` | Normal/Insert | Save file |

### File Navigation

| Key | Mode | Action |
|-----|------|--------|
| `<leader>e` | Normal | Toggle file explorer (Neo-tree) |
| `<leader>ff` | Normal | Find files (Telescope) |
| `<leader>fg` | Normal | Live grep (search in files) |
| `<leader>fb` | Normal | Find buffers |
| `<leader>fr` | Normal | Recent files |

### Window Navigation

| Key | Mode | Action |
|-----|------|--------|
| `<C-h>` | Normal | Go to left window |
| `<C-j>` | Normal | Go to lower window |
| `<C-k>` | Normal | Go to upper window |
| `<C-l>` | Normal | Go to right window |
| `<C-Up/Down/Left/Right>` | Normal | Resize windows |

### Git

| Key | Mode | Action |
|-----|------|--------|
| `<leader>gg` | Normal | Open LazyGit |
| `<leader>gb` | Normal | Git blame line |
| `]h` / `[h` | Normal | Next/prev git hunk |

### LSP (Code Intelligence)

| Key | Mode | Action |
|-----|------|--------|
| `gd` | Normal | Go to definition |
| `gr` | Normal | Go to references |
| `K` | Normal | Hover documentation |
| `<leader>ca` | Normal | Code action |
| `<leader>cr` | Normal | Rename symbol |
| `<leader>cf` | Normal | Format code |

### LÖVE2D Game Development

| Key | Mode | Action |
|-----|------|--------|
| `F5` | Normal | Run LÖVE game (saves all files first) |
| `<leader>rl` | Normal | Run LÖVE in terminal split |

### Shell Script Development

| Key | Mode | Action |
|-----|------|--------|
| `<leader>rx` | Normal | Make script executable and run |
| `<leader>rs` | Normal | Run script in terminal split |

### Editing

| Key | Mode | Action |
|-----|------|--------|
| `J` / `K` | Visual | Move selected text up/down |
| `<` / `>` | Visual | Indent left/right (stays in visual mode) |
| `p` | Visual | Paste without losing yanked text |

## Customization

### Change Colorscheme

Edit `lua/plugins/colorscheme.lua`:

```lua
-- Change from latte to mocha (dark theme)
opts = {
  flavour = "mocha", -- latte, frappe, macchiato, mocha
}
```

Or use a different colorscheme entirely:

```lua
-- Replace catppuccin with tokyonight, gruvbox, etc.
{ "folke/tokyonight.nvim" }
```

### Add More Language Servers

Edit `lua/plugins/coding.lua`:

```lua
servers = {
  -- Add your language server
  your_language_server = {},
}
```

And ensure Mason installs it:

```lua
ensure_installed = {
  "your-language-server",
}
```

### Change Indentation

Edit `lua/config/options.lua`:

```lua
opt.tabstop = 4      -- Change from 2 to 4 spaces
opt.shiftwidth = 4
```

### Add Custom Keybinds

Edit `lua/config/keymaps.lua`:

```lua
keymap.set("n", "<leader>your_key", "<cmd>YourCommand<cr>", { desc = "Description" })
```

## Troubleshooting

### Plugins not loading

```bash
# Remove lazy-lock.json and restart
rm ~/.config/nvim/lazy-lock.json
nvim
```

### Language server not working

```bash
# Check Mason installations
:Mason

# Reinstall a language server
:MasonUninstall lua-language-server
:MasonInstall lua-language-server
```

### Performance issues

- Check `:checkhealth` for issues
- Disable plugins you don't need in `lua/plugins/`
- Reduce `ensure_installed` lists in `lua/plugins/coding.lua`

## LazyVim Extras Enabled

- `lazyvim.plugins.extras.editor.neo-tree` - File explorer
- `lazyvim.plugins.extras.lang.python` - Python support
- `lazyvim.plugins.extras.lang.rust` - Rust support
- `lazyvim.plugins.extras.lang.go` - Go support
- `lazyvim.plugins.extras.lang.json` - JSON support

To enable more extras, edit `lua/config/lazy.lua` and add:

```lua
{ import = "lazyvim.plugins.extras.category.plugin" },
```

See available extras: https://www.lazyvim.org/extras

## Resources

- [LazyVim Docs](https://www.lazyvim.org/)
- [Neovim Docs](https://neovim.io/doc/)
- [Lazy.nvim](https://github.com/folke/lazy.nvim)
- [Mason.nvim](https://github.com/williamboman/mason.nvim)

## Notes

- All your personal customizations should go in `lua/plugins/` or `lua/config/`
- LazyVim provides sensible defaults, this config just adds on top
- Press `<leader>sk` in neovim to see ALL available keybindings
- Use `:Lazy` to manage plugins
- Use `:Mason` to manage language servers
- Everything is commented - read the files to understand what's happening!
