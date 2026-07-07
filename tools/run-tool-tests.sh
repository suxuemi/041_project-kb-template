#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

bash tools/build-index.sh
bash tools/wiki-lint.sh
bash tools/check-links.sh
bash tools/check-template-leakage.sh

echo "工具测试通过"
