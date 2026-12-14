#!/usr/bin/env bash
# tree-export.sh — 生成目录树并保存为 TREE.md
# 用法: ./tree-export.sh [目录，默认为当前目录]

set -euo pipefail

TARGET_DIR="${1:-.}"
OUTPUT="TREE.md"

if [ ! -d "$TARGET_DIR" ]; then
  echo "错误：$TARGET_DIR 不是目录"
  exit 1
fi

{
  echo "# 目录结构"
  echo
  echo '```'
  if command -v tree >/dev/null 2>&1; then
    tree -a -I '.git|backups|__pycache__|*.pyc' "$TARGET_DIR"
  else
    find "$TARGET_DIR" -not -path '*/.git/*' -not -path '*/backups/*' \
      | sed "s|^$TARGET_DIR||" | sort
  fi
  echo '```'
} > "$OUTPUT"

echo "已生成: $OUTPUT"
