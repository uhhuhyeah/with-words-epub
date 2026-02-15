#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

pandoc "with-words.md" \
  -f markdown+hard_line_breaks \
  -o "With Words.epub" \
  --metadata-file=metadata.yaml \
  --toc \
  --toc-depth=3 \
  --split-level=3 \
  --css=poetry.css \
  --epub-cover-image=with-words-cover.png

echo "Built: With Words.epub"
