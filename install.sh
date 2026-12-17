#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DSH_HOME_DIR="${DSH_HOME:-$HOME/.dsh}"
TARGET_DIR="$DSH_HOME_DIR/dsh-pet"

mkdir -p "$TARGET_DIR/pet/naiwa-animation"

cp "$SCRIPT_DIR/pet/naiwa-config.json" "$TARGET_DIR/pet/naiwa-config.json"
cp "$SCRIPT_DIR/pet/naiwa-avatar.png" "$TARGET_DIR/pet/naiwa-avatar.png"
cp "$SCRIPT_DIR/pet/naiwa-animation/"*.webm "$TARGET_DIR/pet/naiwa-animation/"

echo "已安装奶蛙宠物包到: $TARGET_DIR/pet/"

if [[ "${1:-}" == "--only-naiwa" ]]; then
  if [[ -f "$TARGET_DIR/main-config.jsonc" ]]; then
    cp "$TARGET_DIR/main-config.jsonc" "$TARGET_DIR/main-config.jsonc.bak"
    echo "已备份原配置到: $TARGET_DIR/main-config.jsonc.bak"
  fi
  cp "$SCRIPT_DIR/main-config.jsonc" "$TARGET_DIR/main-config.jsonc"
  echo "已应用仅显示奶蛙配置: $TARGET_DIR/main-config.jsonc"
fi

echo ""
echo "安装完成！运行以下命令启动："
echo "  dsh-pet-standalone"
