#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <xhs_url> <output_dir> [format]" >&2
  exit 1
fi

URL="$1"
OUTDIR="$2"
FORMAT="${3:-best}"
mkdir -p "$OUTDIR"

exec yt-dlp \
  --cookies-from-browser chrome \
  -f "$FORMAT" \
  -o "$OUTDIR/%(title)s [%(id)s].%(ext)s" \
  "$URL"
