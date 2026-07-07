#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

fail=0

err() {
  echo "ERROR: $*" >&2
  fail=1
}

valid_name_re='^([a-z0-9_][a-z0-9_.-]*|README)\.md$'
doc_ids_tmp="$(mktemp)"

while IFS= read -r f; do
  base="$(basename "$f")"
  if [[ ! "$base" =~ $valid_name_re ]]; then
    err "wiki 文件名不合法: $f"
  fi

  first="$(sed -n '1p' "$f")"
  if [ "$first" != "---" ]; then
    err "缺少 frontmatter: $f"
    continue
  fi

  fm="$(awk '
    NR==1 && $0=="---"{in_fm=1; next}
    in_fm && $0=="---"{exit}
    in_fm{print}
  ' "$f")"
  for key in doc_id title description status updated; do
    if ! printf '%s\n' "$fm" | grep -q "^${key}:"; then
      err "缺少 frontmatter 字段 '$key': $f"
    fi
  done

  doc_id="$(printf '%s\n' "$fm" | awk -F: '/^doc_id:/{sub(/^[[:space:]]*/, "", $2); print $2; exit}')"
  if [ -n "$doc_id" ]; then
    if [[ ! "$doc_id" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
      err "doc_id 必须是 kebab-case: $f -> $doc_id"
    fi
    printf '%s\t%s\n' "$doc_id" "$f" >>"$doc_ids_tmp"
  fi
done < <(find wiki -type f -name '*.md' | sort)

if [ -s "$doc_ids_tmp" ]; then
  while IFS= read -r doc_id; do
    [ -n "$doc_id" ] || continue
    matches="$(awk -F '\t' -v id="$doc_id" '$1==id{print $2}' "$doc_ids_tmp")"
    count="$(printf '%s\n' "$matches" | sed '/^$/d' | wc -l | tr -d ' ')"
    if [ "$count" -gt 1 ]; then
      err "doc_id 重复 '$doc_id': $(printf '%s' "$matches" | tr '\n' ' ')"
    fi
  done < <(cut -f1 "$doc_ids_tmp" | sort | uniq -d)
fi
rm -f "$doc_ids_tmp"

secret_tmp="/tmp/wiki-lint-secrets.$$"
if grep -RInE 'sk-[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN (RSA |OPENSSH |EC )?PRIVATE KEY-----' . \
  --exclude-dir=.git --exclude-dir=node_modules --exclude='wiki-lint.sh' >"$secret_tmp"; then
  cat "$secret_tmp" >&2
  err "疑似密钥泄漏"
fi
rm -f "$secret_tmp"

if [ "$fail" -ne 0 ]; then
  echo "wiki-lint 未通过" >&2
  exit 1
fi

echo "wiki-lint 通过"
