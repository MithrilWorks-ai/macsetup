#!/usr/bin/env bash
set -euo pipefail

echo "=== Step 1: Xcode Command Line Tools ==="
if ! xcode-select -p >/dev/null 2>&1; then
  echo "Installing Xcode Command Line Tools..."
  xcode-select --install || true
  echo ">> If a dialog appears, accept and wait for install to finish, then re-run this script."
else
  echo "Xcode Command Line Tools already installed."
fi

echo "=== Step 2: Homebrew ==="
if ! command -v brew >/dev/null 2>&1; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "Homebrew already installed. Updating..."
  brew update
fi

# Ensure brew shellenv is in ~/.zshrc
ZSHRC="${HOME}/.zshrc"
BREW_LINE='eval "$(/opt/homebrew/bin/brew shellenv)"'

if ! grep -Fq "$BREW_LINE" "$ZSHRC" 2>/dev/null; then
  echo "Adding Homebrew shellenv to $ZSHRC"
  {
    echo ""
    echo "# Homebrew"
    echo "$BREW_LINE"
  } >> "$ZSHRC"
fi

# Load brew in current shell
eval "$(/opt/homebrew/bin/brew shellenv)"

echo "=== Step 3: Basic CLI tools ==="
brew install git gh jq ripgrep fzf tree tmux neovim

echo "=== Optional: GUI tools (comment out if you don't want them) ==="
brew install --cask iterm2 raycast || true

echo "Base setup complete. Open a new terminal to ensure .zshrc changes are loaded."

