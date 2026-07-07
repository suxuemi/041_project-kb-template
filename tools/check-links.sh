#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

fail=0

err() {
  echo "链接错误: $*" >&2
  fail=1
}

while IFS= read -r file; do
  dir="$(dirname "$file")"
  while IFS= read -r raw_target; do
    target="$raw_target"

    case "$target" in
      http://*|https://*|mailto:*|"#"*|"")
        continue
        ;;
    esac

    target="${target%%#*}"
    target="${target%%\?*}"
    target="${target#<}"
    target="${target%>}"

    [ -n "$target" ] || continue

    if [[ "$target" = /* ]]; then
      if [ ! -e "$target" ]; then
        err "$file -> $raw_target"
      fi
    else
      if [ ! -e "$dir/$target" ]; then
        err "$file -> $raw_target"
      fi
    fi
  done < <(grep -Eo '\[[^]]+\]\([^)]+\)' "$file" | sed -E 's/^.*\]\(([^)]+)\)$/\1/' || true)
done < <(find . -path './.git' -prune -o -path './node_modules' -prune -o -type f -name '*.md' -print | sort)

if [ "$fail" -ne 0 ]; then
  echo "链接检查未通过" >&2
  exit 1
fi

echo "链接检查通过"

