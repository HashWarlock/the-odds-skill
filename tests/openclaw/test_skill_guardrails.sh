#!/usr/bin/env bash
set -euo pipefail

file="skills/the-odds-api/SKILL.md"

rg -q '^## OpenClaw Response Contract$' "$file" || { echo "Missing OpenClaw Response Contract"; exit 1; }
rg -q '^## Clarification Policy$' "$file" || { echo "Missing Clarification Policy"; exit 1; }
rg -q 'Do not call /historical/ without explicit user confirmation' "$file" || { echo "Missing historical confirmation rule"; exit 1; }
rg -q 'If THE_ODDS_API_KEY is unset: stop and return setup command' "$file" || { echo "Missing unset key behavior"; exit 1; }
