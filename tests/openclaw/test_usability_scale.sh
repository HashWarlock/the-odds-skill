#!/usr/bin/env bash
set -euo pipefail

file="skills/the-odds-api/openclaw-usability-scale.md"

test -f "$file" || { echo "Missing usability scale doc"; exit 1; }
rg -q '^# OpenClaw Usability Scale$' "$file" || { echo "Missing document title"; exit 1; }
rg -q '^## Dimensions$' "$file" || { echo "Missing Dimensions section"; exit 1; }
rg -q '^## Scoring Rubric \(1-5\)$' "$file" || { echo "Missing 1-5 rubric section"; exit 1; }
rg -q '^## Release Gate$' "$file" || { echo "Missing Release Gate section"; exit 1; }
