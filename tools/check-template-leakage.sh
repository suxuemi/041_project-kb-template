#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

blocklist="${1:-tools/template-blocklist.txt}"

if [ ! -f "$blocklist" ]; then
  echo "模板泄漏检查跳过：未找到 $blocklist"
  exit 0
fi

pattern="$(grep -vE '^[[:space:]]*(#|$)' "$blocklist" | paste -sd '|' -)"

if [ -z "$pattern" ]; then
  echo "模板泄漏检查跳过：词表为空"
  exit 0
fi

if rg -n "$pattern" . \
  --glob '!tools/template-blocklist.txt' \
  --glob '!.git/**' \
  --glob '!node_modules/**'; then
  echo "模板泄漏检查未通过：发现疑似来源项目词" >&2
  exit 1
fi

echo "模板泄漏检查通过"

