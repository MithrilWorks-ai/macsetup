#!/usr/bin/env bash
set -euo pipefail

eval "$(/opt/homebrew/bin/brew shellenv)"

echo "=== Install Visual Studio Code ==="
if ! ls /Applications | grep -qi "Visual Studio Code.app"; then
  brew install --cask visual-studio-code
else
  echo "VS Code already installed."
fi

echo "=== Ensure 'code' CLI is available ==="
# VS Code may have a helper to install 'code' into PATH.
# If this fails, open VS Code and run: Command Palette -> 'Shell Command: Install 'code' command in PATH'
if ! command -v code >/dev/null 2>&1; then
  echo ">> 'code' CLI not found. You may need to:
  1) Open VS Code
  2) Press Cmd+Shift+P
  3) Run: 'Shell Command: Install 'code' command in PATH'
  Then re-run this script."
  exit 1
fi

echo "=== Install core VS Code extensions ==="
code --install-extension ms-python.python
code --install-extension ms-python.vscode-pylance
code --install-extension ms-toolsai.jupyter
code --install-extension vscjava.vscode-java-pack
code --install-extension ms-azuretools.vscode-docker
code --install-extension ms-kubernetes-tools.vscode-kubernetes-tools
code --install-extension redhat.vscode-yaml
code --install-extension ms-vscode-remote.remote-containers

echo "=== Install AI router (Continue.dev) ==="
code --install-extension continuedev.continue

echo "VS Code and core extensions installed."
echo "Next: configure Continue in VS Code with your OpenAI / Anthropic keys (UI step)."

