#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "sop-gate skipped: not a git repository"
  exit 0
fi

base="${1:-HEAD~1}"
if ! git rev-parse --verify "$base" >/dev/null 2>&1; then
  echo "sop-gate skipped: base '$base' is unavailable"
  exit 0
fi

changed="$(git diff --name-only "$base"...HEAD -- wiki || true)"
if [ -z "$changed" ]; then
  echo "sop-gate passed: no wiki changes"
  exit 0
fi

if printf '%s\n' "$changed" | grep -q '^wiki/log\.md$'; then
  echo "sop-gate passed"
  exit 0
fi

echo "ERROR: wiki changed without wiki/log.md update" >&2
printf '%s\n' "$changed" >&2
exit 1

