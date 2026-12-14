#!/usr/bin/env bash
# backup.sh — 给指定文件生成带时间戳的备份
set -euo pipefail
if [ $# -ne 1 ]; then echo "用法: $0 <文件路径>"; exit 1; fi
SOURCE="$1"
if [ ! -f "$SOURCE" ]; then echo "错误：$SOURCE 不是文件或不存在"; exit 1; fi
BACKUP_DIR="./backups"
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date '+%Y%m%d-%H%M%S')
BASENAME=$(basename "$SOURCE")
DEST="$BACKUP_DIR/${BASENAME}.${TIMESTAMP}.bak"
cp "$SOURCE" "$DEST"
echo "已备份: $SOURCE -> $DEST"
