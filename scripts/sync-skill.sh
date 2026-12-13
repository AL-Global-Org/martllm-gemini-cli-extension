#!/usr/bin/env bash
# Refresh the bundled skill from the live one (https://martllm.com/SKILL.md), then run
# ../check.sh, bump "version" in gemini-extension.json and tag the release (see PUBLISH.md).
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp)
curl -fsSL https://martllm.com/SKILL.md -o "$tmp"
head -1 "$tmp" | grep -qx -- '---' || { echo "not a SKILL.md" >&2; rm -f "$tmp"; exit 1; }
grep -q '^name: martllm$' "$tmp" || { echo "SKILL.md has no 'name: martllm'" >&2; rm -f "$tmp"; exit 1; }
mv "$tmp" skills/martllm/SKILL.md
git diff --stat -- skills/martllm/SKILL.md 2>/dev/null || true
