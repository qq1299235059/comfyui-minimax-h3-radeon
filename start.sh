#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ -f "${SCRIPT_DIR}/.env.radeon" ]]; then
  source "${SCRIPT_DIR}/.env.radeon"
fi

COMFY_DIR="${COMFY_DIR:-${SCRIPT_DIR}/ComfyUI}"
VENV_DIR="${VENV_DIR:-${SCRIPT_DIR}/.venv}"
HOST="${COMFY_HOST:-0.0.0.0}"
PORT="${COMFY_PORT:-8188}"

export PYTORCH_TUNABLEOP_ENABLED="${PYTORCH_TUNABLEOP_ENABLED:-1}"
export TORCH_ROCM_AOTRITON_ENABLE_EXPERIMENTAL="${TORCH_ROCM_AOTRITON_ENABLE_EXPERIMENTAL:-1}"

echo "============================================================"
echo "  启动 ComfyUI (AMD Radeon Cloud / MiniMax H3)"
echo "  监听地址: http://${HOST}:${PORT}"
echo "  GPU: ${GPU_NAME:-AMD GPU} (${VRAM_GB:-?} GB) | 量化: ${SELECTED_QUANT:-int8}"
echo "============================================================"

cd "$COMFY_DIR"
exec "${VENV_DIR}/bin/python" main.py --listen "$HOST" --port "$PORT" "$@"
