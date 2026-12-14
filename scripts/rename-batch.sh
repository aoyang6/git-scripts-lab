#!/usr/bin/env bash
# rename-batch.sh — 给当前目录下的普通文件加序号前缀
# 用法: ./rename-batch.sh [目录，默认为当前目录]

set -euo pipefail

TARGET_DIR="${1:-.}"

if [ ! -d "$TARGET_DIR" ]; then
  echo "错误：$TARGET_DIR 不是目录"
  exit 1
fi

cd "$TARGET_DIR"

i=1
for file in *; do
  [ -f "$file" ] || continue
  # 跳过已经带序号的文件，避免重复运行越加越长
  if [[ "$file" =~ ^[0-9]{2}_ ]]; then
    continue
  fi
  newname=$(printf "%02d_%s" "$i" "$file")
  if [ -e "$newname" ]; then
    echo "跳过: $newname 已存在"
  else
    mv -- "$file" "$newname"
    echo "$file -> $newname"
  fi
  i=$((i + 1))
done
