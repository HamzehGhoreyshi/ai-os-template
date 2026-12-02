#!/usr/bin/env bash
# Build one file for models without folder access (web chats, local models).
set -e
cd "$(dirname "$0")/.."
OUT=dist/context.md
mkdir -p dist
{
  echo "# AI OS — context bundle (generated $(date +%F))"
  echo "Note: you have no file access. Write outputs in chat. Propose memory changes as a list at the end."
  for f in AGENTS.md 00_identity/profile.md 00_identity/preferences.md 00_identity/voice.md 10_context/INDEX.md 30_skills/INDEX.md; do
    echo; echo "---"; echo "<!-- FILE: $f -->"; cat "$f"
  done
  for f in 10_context/projects/*.md; do
    case "$f" in *_TEMPLATE*) continue;; esac
    echo; echo "---"; echo "<!-- FILE: $f -->"; cat "$f"
  done
} > "$OUT"
echo "built $OUT ($(wc -w < "$OUT") words)"
