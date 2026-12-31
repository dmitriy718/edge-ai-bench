#!/usr/bin/env bash
# Single-slot llama.cpp server wrapper tuned for an 8 GB RTX 5060 Laptop GPU (7,709 MiB usable)
set -euo pipefail

BASE="/opt/local-ai"
BIN="$BASE/llama/llama-server"
MODELS="$BASE/models"
HOST="${HOST:-127.0.0.1}"
PORT="${PORT:-8080}"

export LD_LIBRARY_PATH="$BASE/llama:$BASE/llama/cudart-lib:${LD_LIBRARY_PATH:-}"
export GGML_CUDA_DISABLE_GRAPHS=1

case "${1:-bonsai}" in
  bonsai)
    MODEL="$MODELS/Ternary-Bonsai-2.5-27B-PTQ1_0-mtp.gguf"
    ALIAS="bonsai-2.5-27b"
    CTX="${CTX:-64000}"
    EXTRA=(--temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 --presence-penalty 0.0 --repeat-penalty 1.0)
    ;;
  bonsai-uncensored)
    MODEL="$MODELS/Huihui-Qwen3.8-27B-abliterated-Ternary-Bonsai-PTQ1_0.gguf"
    ALIAS="bonsai-27b-uncensored"
    CTX="${CTX:-32768}"
    EXTRA=(--temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0)
    ;;
  qwen14-uncensored)
    MODEL="$MODELS/huihui-ai_Qwen3-14B-abliterated-IQ3_M.gguf"
    ALIAS="qwen3-14b-uncensored"
    CTX="${CTX:-16384}"
    EXTRA=(--temp 0.6 --top-p 0.95 --top-k 20 --min-p 0.0)
    ;;
  *)
    echo "Usage: $0 {bonsai|bonsai-uncensored|qwen14-uncensored}" >&2
    exit 2
    ;;
esac

exec "$BIN" \
  --model "$MODEL" --alias "$ALIAS" \
  --host "$HOST" --port "$PORT" \
  -ngl 99 -c "$CTX" -b 256 -ub 128 -np 1 \
  --flash-attn on --cache-type-k q4_0 --cache-type-v q4_0 \
  --jinja "${EXTRA[@]}"
