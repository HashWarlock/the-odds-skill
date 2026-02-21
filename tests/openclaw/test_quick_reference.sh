#!/usr/bin/env bash
set -euo pipefail

file="skills/the-odds-api/openclaw-quick-reference.md"

test -f "$file" || { echo "Missing quick reference doc"; exit 1; }
rg -q '^# OpenClaw Quick Reference$' "$file" || { echo "Missing title"; exit 1; }
rg -q '^## Prompt Templates$' "$file" || { echo "Missing prompt templates"; exit 1; }
rg -q '^## Sport Key Aliases$' "$file" || { echo "Missing sport aliases"; exit 1; }
rg -q '^## Output Style Examples$' "$file" || { echo "Missing output examples"; exit 1; }
