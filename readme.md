# Mac Dev Environment – AI-First Setup (M4 Pro)

This repo / doc describes a clean, opinionated development setup on a MacBook Pro (Apple Silicon, M4 Pro, 48 GB RAM) optimized for:

- AI-assisted coding (cloud + local)
- Python, Java, Node development
- Docker + local Kubernetes
- Lightweight ML/LLM experimentation (PyTorch, MLX, Ollama)

Everything is driven by a small set of shell scripts so you can rebuild the environment without “snowflake” configs.

---

## 1. Prerequisites

- macOS (Apple Silicon – M-series; tested on M4 Pro)
- Xcode installed from the App Store (for compilers & SDKs)
- Default shell: `zsh`
- Stable internet connection for initial installs

> **Note:** These scripts are designed to be idempotent. You can re-run them safely; they’ll skip already-installed components where possible.

---

## 2. What This Setup Gives You

**Core tools**

- Homebrew as the only system package manager
- Git, GitHub CLI, and common CLI utilities (jq, ripgrep, fzf, tree, tmux, etc.)

**Runtimes**

- `mise` as a single runtime manager  
- Global defaults for:
  - Python 3 (via `mise` or Homebrew depending on your preference)
  - Node.js
  - Java (Temurin 21)

**Editor & AI**

- Visual Studio Code (Apple Silicon build)
- Key extensions:
  - Python, Pylance, Jupyter
  - Java Extension Pack
  - Docker
  - Kubernetes
  - YAML
  - Dev Containers
  - Continue (AI coding assistant / model router)
- Continue configured to:
  - Use **local models via Ollama**
  - Optionally use **cloud models** (OpenAI/Anthropic) as secondary providers

**Containers & Kubernetes**

- One container engine (OrbStack or Docker Desktop – you choose)
- Kubernetes tools:
  - `kubectl`
  - `kind`
  - `helm`
  - `k9s`
- A local `kind` dev cluster named `dev`

**ML / LLM**

- A dedicated `ml-labs/base-ml-env` Python project:
  - Virtual environment (`.venv`)
  - PyTorch (Apple Silicon / MPS)
  - Core Python ML stack (numpy, pandas, matplotlib, scikit-learn)
  - Optional Apple MLX (`mlx`, `mlx-lm`)
- Ollama installed via Homebrew (cask)
- Base models pulled:
  - `llama3.1:8b` (general)
  - `qwen2.5-coder:7b` (coding)
  - `deepseek-coder:6.7b` (coding)

**Cloud / Infra**

- CLIs for:
  - AWS
  - Azure
  - Google Cloud
  - Terraform

**Project layout**

Creates a top-level `~/dev` folder with:

- `services/` – application and microservice code
- `cloud/` – Terraform, Helm charts, K8s manifests
- `ml-labs/` – ML & LLM experiments (including base PyTorch env)
- `tools/` – helper scripts, utilities
- `llm/` – prompts, model notes, and AI assistant configuration

---

## 3. Script Overview

All scripts are intended to be run from your home directory or any folder of your choice. After copying them, make them executable with:

```bash
chmod +x 01_base_setup.sh 02_runtimes_mise.sh 03_vscode_and_ai.sh \
        04_containers_k8s.sh 05_python_ml_setup.sh 06_ollama_local_llm.sh \
        07_cloud_and_cleanup.sh
