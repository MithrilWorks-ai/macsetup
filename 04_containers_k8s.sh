#!/usr/bin/env bash
set -euo pipefail

eval "$(/opt/homebrew/bin/brew shellenv)"

echo "=== Install container engine (choose ONE) ==="

# Option A: OrbStack (recommended for Mac performance)
if ! command -v orb >/dev/null 2>&1 && ! ls /Applications | grep -qi "OrbStack.app"; then
  echo "Installing OrbStack..."
  brew install --cask orbstack
else
  echo "OrbStack already installed or command 'orb' exists."
fi

# Option B: Docker Desktop (comment out if not needed)
# if ! ls /Applications | grep -qi "Docker.app"; then
#   echo "Installing Docker Desktop..."
#   brew install --cask docker
# else
#   echo "Docker Desktop already installed."
# fi

echo "=== Install Kubernetes tools ==="
brew install kubectl kind helm k9s

echo "=== Create local kind cluster (named 'dev') ==="
if ! kubectl config get-contexts | grep -q "kind-dev"; then
  kind create cluster --name dev
else
  echo "kind cluster 'dev' already exists."
fi

echo "Setting current context to kind-dev"
kubectl config use-context kind-dev

echo "Containers and Kubernetes tooling set up."

