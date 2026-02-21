#!/usr/bin/env bash
set -euo pipefail

file="README.md"

rg -q '^## OpenClaw Quick Start$' "$file" || { echo "Missing OpenClaw Quick Start section"; exit 1; }
rg -q '^## OpenClaw Prompt Patterns$' "$file" || { echo "Missing OpenClaw Prompt Patterns section"; exit 1; }
rg -q '^## OpenClaw Troubleshooting$' "$file" || { echo "Missing OpenClaw Troubleshooting section"; exit 1; }
rg -q 'THE_ODDS_API_KEY' "$file" || { echo "Missing API key guidance"; exit 1; }
rg -q 'OpenClaw — add to `~/.openclaw/openclaw.json`' "$file" || { echo "Missing OpenClaw JSON credential setup"; exit 1; }
rg -q 'Other platforms — set environment variables' "$file" || { echo "Missing other-platform env guidance"; exit 1; }
