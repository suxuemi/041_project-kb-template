#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

out="wiki/meta/index.md"
tmp="$(mktemp)"

count="$(find wiki -type f -name '*.md' ! -path 'wiki/meta/index.md' | wc -l | tr -d ' ')"

cat >"$tmp" <<EOF
---
doc_id: meta-index
title: 全局文档索引
description: 自动生成的完整 wiki 文档索引
status: final
confidence: high
phase: both
updated: $(date +%F)
owner: "@team"
---

# 全局文档索引

由 \`tools/build-index.sh\` 自动生成。不要手工编辑本文件。

wiki 文档总数：${count}

| 文档 | 说明 |
|---|---|
EOF

while IFS= read -r f; do
  title="$(awk '
    BEGIN{in_fm=0}
    NR==1 && $0=="---"{in_fm=1; next}
    in_fm && $0=="---"{exit}
    in_fm && /^title:[[:space:]]*/{sub(/^title:[[:space:]]*/, ""); gsub(/^"|"$/, ""); print; exit}
  ' "$f")"
  desc="$(awk '
    BEGIN{in_fm=0}
    NR==1 && $0=="---"{in_fm=1; next}
    in_fm && $0=="---"{exit}
    in_fm && /^description:[[:space:]]*/{sub(/^description:[[:space:]]*/, ""); gsub(/^"|"$/, ""); print; exit}
  ' "$f")"
  [ -n "$title" ] || title="$f"
  [ -n "$desc" ] || desc="-"
  rel="${f#wiki/}"
  printf '| [%s](../%s) | %s |\n' "$title" "$rel" "$desc" >>"$tmp"
done < <(find wiki -type f -name '*.md' ! -path 'wiki/meta/index.md' | sort)

mv "$tmp" "$out"

adr_out="wiki/meta/adr-index.md"
tmp="$(mktemp)"
cat >"$tmp" <<EOF
---
doc_id: meta-adr-index
title: ADR 索引
description: 自动生成的 ADR 标题索引
status: final
confidence: high
phase: both
updated: $(date +%F)
owner: "@team"
---

# ADR 索引

由 \`tools/build-index.sh\` 自动生成。

| ADR | 标题 |
|---|---|
EOF

grep -E '^## ADR-[0-9]+' wiki/adr.md | sed 's/^## //' | while IFS= read -r line; do
  id="$(printf '%s' "$line" | awk '{print $1}')"
  title="$(printf '%s' "$line" | sed 's/^[^ ]* *- *//')"
  printf '| %s | %s |\n' "$id" "$title" >>"$tmp"
done

mv "$tmp" "$adr_out"

echo "已生成 wiki 索引。"
