#!/usr/bin/env bash
set -euo pipefail

eval "$(/opt/homebrew/bin/brew shellenv)"

echo "=== Install mise (runtime manager) ==="
if ! command -v mise >/dev/null 2>&1; then
  brew install mise
else
  echo "mise already installed."
fi

ZSHRC="${HOME}/.zshrc"
MISE_LINE='eval "$(mise activate zsh)"'

if ! grep -Fq "$MISE_LINE" "$ZSHRC" 2>/dev/null; then
  echo "Adding mise activation to $ZSHRC"
  {
    echo ""
    echo "# mise runtime manager"
    echo "$MISE_LINE"
  } >> "$ZSHRC"
fi

# Activate mise in this shell
eval "$(mise activate zsh)"

echo "=== Install global runtimes with mise ==="
# Adjust versions if you prefer specific ones
mise use -g python@3.12
mise use -g node@22
mise use -g java@temurin-21

echo "Runtimes installed and set as global defaults."
echo "Open a new terminal or source your .zshrc to ensure mise is active."

