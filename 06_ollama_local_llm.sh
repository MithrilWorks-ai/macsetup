#!/usr/bin/env bash
set -euo pipefail

# Make sure Homebrew is available in this shell
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

echo "=== Install Ollama (macOS) ==="

if ! command -v ollama >/dev/null 2>&1; then
  echo "Ollama not found, installing via Homebrew cask..."
  brew install --cask ollama
else
  echo "Ollama already installed."
fi

echo "=== Start Ollama app (if not already running) ==="
# This will launch the GUI app and the background service if needed
open -ga Ollama || true

# Give it a moment to spin up
sleep 8

echo "=== Pull base models ==="
# General-purpose model (adjust as you like)
ollama pull llama3.1:8b || true

# Coding-focused models
ollama pull qwen2.5-coder:7b || true
ollama pull deepseek-coder:6.7b || true

echo "=== Done ==="
echo "Ollama is installed, running, and has some base models pulled."
echo "Next: point Continue.dev in VS Code to 'http://localhost:11434' and choose a default local coding model, e.g. 'qwen2.5-coder:7b'."

