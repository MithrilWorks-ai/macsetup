#!/usr/bin/env zsh
set -euo pipefail

eval "$(/opt/homebrew/bin/brew shellenv)"

echo "=== Create dev root folders ==="
DEV_ROOT="${HOME}/dev"
mkdir -p "${DEV_ROOT}/services" \
         "${DEV_ROOT}/cloud" \
         "${DEV_ROOT}/ml-labs" \
         "${DEV_ROOT}/tools" \
         "${DEV_ROOT}/llm"

echo "Dev root: ${DEV_ROOT}"

echo "=== Create ML lab project ==="
ML_LABS="${DEV_ROOT}/ml-labs"
LAB_PROJ="${ML_LABS}/base-ml-env"

if [ ! -d "$LAB_PROJ" ]; then
  mkdir -p "$LAB_PROJ"
fi

cd "$LAB_PROJ"

echo "=== Create Python virtual environment for ML lab ==="
if [ ! -d ".venv" ]; then
  python3 -m venv .venv
fi

# shellcheck disable=SC1091
source .venv/bin/activate

echo "Upgrading pip, setuptools, wheel..."
pip install --upgrade pip setuptools wheel

echo "=== Install core ML packages ==="
# For PyTorch on Mac / M-series, official instructions may change.
# Check https://pytorch.org/get-started/locally/ if this ever fails or for newer commands.
pip install "torch" "torchvision" "torchaudio"

pip install numpy pandas matplotlib scikit-learn jupyter

echo "=== Optional: Apple MLX packages ==="
pip install mlx mlx-lm

echo "ML lab environment ready at: ${LAB_PROJ}"
echo "To use it later:"
echo "  cd ${LAB_PROJ}"
echo "  source .venv/bin/activate"

