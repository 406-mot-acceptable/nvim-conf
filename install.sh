#!/bin/bash
# Neovim setup installation script
# This script installs all dependencies and sets up the nvim config

set -e

echo "==================================="
echo "Neovim Setup Installation Script"
echo "==================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running on Arch-based system
if ! command -v pacman &> /dev/null; then
    echo -e "${RED}Error: This script is for Arch-based systems only${NC}"
    exit 1
fi

echo -e "${YELLOW}Checking for required packages...${NC}"

# List of required packages
REQUIRED_PACKAGES=(
    "neovim"
    "ripgrep"
    "fd"
    "fzf"
    "lazygit"
    "git"
    "lua"
    "python"
    "gcc"
)

# Optional packages (don't fail if not installed)
OPTIONAL_PACKAGES=(
    "rust"
    "go"
    "love"  # LÖVE2D game engine
)

# Check and install required packages
MISSING_PACKAGES=()
for pkg in "${REQUIRED_PACKAGES[@]}"; do
    if ! pacman -Q "$pkg" &> /dev/null; then
        MISSING_PACKAGES+=("$pkg")
    fi
done

if [ ${#MISSING_PACKAGES[@]} -gt 0 ]; then
    echo -e "${YELLOW}Missing required packages: ${MISSING_PACKAGES[*]}${NC}"
    echo -e "${YELLOW}Installing missing packages...${NC}"
    sudo pacman -S --needed "${MISSING_PACKAGES[@]}"
else
    echo -e "${GREEN}All required packages are installed${NC}"
fi

# Check for optional packages
echo ""
echo -e "${YELLOW}Checking for optional packages...${NC}"
MISSING_OPTIONAL=()
for pkg in "${OPTIONAL_PACKAGES[@]}"; do
    if ! pacman -Q "$pkg" &> /dev/null; then
        MISSING_OPTIONAL+=("$pkg")
    fi
done

if [ ${#MISSING_OPTIONAL[@]} -gt 0 ]; then
    echo -e "${YELLOW}Optional packages not installed: ${MISSING_OPTIONAL[*]}${NC}"
    echo -e "You can install them later with: sudo pacman -S ${MISSING_OPTIONAL[*]}"
fi

# Create undo directory for persistent undo
echo ""
echo -e "${YELLOW}Creating undo directory...${NC}"
mkdir -p ~/.vim/undodir

# Backup existing config if it exists
if [ -d ~/.config/nvim ] || [ -f ~/.config/nvim ]; then
    BACKUP_DIR=~/.config/nvim.backup.$(date +%Y%m%d_%H%M%S)
    echo -e "${YELLOW}Backing up existing config to $BACKUP_DIR${NC}"
    mv ~/.config/nvim "$BACKUP_DIR"
fi

# If this script is being run from the nvim directory, don't clone
if [ -f "$(dirname "$0")/init.lua" ]; then
    echo -e "${GREEN}Config already in place${NC}"
else
    echo -e "${YELLOW}Cloning neovim config...${NC}"
    # User should replace this URL with their own repo
    echo -e "${RED}TODO: Update this script with your git repo URL${NC}"
    # git clone YOUR_REPO_URL ~/.config/nvim
fi

echo ""
echo -e "${GREEN}==================================="
echo -e "Installation complete!"
echo -e "===================================${NC}"
echo ""
echo "Next steps:"
echo "1. Run 'nvim' to start neovim"
echo "2. Lazy.nvim will automatically install all plugins"
echo "3. Mason will automatically install language servers"
echo "4. Wait for everything to finish installing"
echo "5. Restart nvim and you're good to go!"
echo ""
echo "Key bindings:"
echo "  - F5: Run LÖVE game"
echo "  - <leader>gg: Open LazyGit"
echo "  - <leader>e: Toggle file explorer"
echo "  - <leader>ff: Find files"
echo "  - <leader>fg: Live grep"
echo "  - <leader>rx: Make script executable and run"
echo ""
echo "Use <leader>sk to see all keybindings (Space-sk by default)"
