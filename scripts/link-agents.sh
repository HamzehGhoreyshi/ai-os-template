#!/usr/bin/env bash
# Make every model's expected boot file point to the single AGENTS.md
set -e
cd "$(dirname "$0")/.."
for f in CLAUDE.md GEMINI.md; do
  ln -sf AGENTS.md "$f"
  echo "linked $f -> AGENTS.md"
done
# Windows: symlinks may not work. Instead create CLAUDE.md containing one line: @AGENTS.md
