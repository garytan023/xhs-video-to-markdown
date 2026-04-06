#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <input_video> <output_mp3>" >&2
  exit 1
fi

INPUT="$1"
OUTPUT="$2"
mkdir -p "$(dirname "$OUTPUT")"

exec ffmpeg -y -i "$INPUT" -vn -acodec mp3 -ar 16000 -ac 1 "$OUTPUT"
