#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 3 ]]; then
  echo "Usage: $0 <input_audio> <output_prefix> <model_path> [language]" >&2
  exit 1
fi

INPUT="$1"
OUTPUT_PREFIX="$2"
MODEL="$3"
LANG="${4:-zh}"
WHISPER_CLI="${WHISPER_CLI:-/opt/homebrew/bin/whisper-cli}"

if [[ ! -x "$WHISPER_CLI" ]]; then
  echo "whisper-cli not found at: $WHISPER_CLI" >&2
  exit 1
fi

if [[ ! -f "$MODEL" ]]; then
  echo "model not found: $MODEL" >&2
  exit 1
fi

mkdir -p "$(dirname "$OUTPUT_PREFIX")"

exec "$WHISPER_CLI" \
  -m "$MODEL" \
  -f "$INPUT" \
  -l "$LANG" \
  -otxt \
  -of "$OUTPUT_PREFIX" \
  -np
