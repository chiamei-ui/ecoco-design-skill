#!/bin/bash
# 打包 ecoco-design 成可分享的 zip 檔

VERSION="v2.1"
OUTPUT="ecoco-design-${VERSION}.zip"

zip -r "$OUTPUT" \
  SKILL.md \
  ECOCO_DESIGN.md \
  README.md \
  references/ \
  assets/catalog.md \
  assets/logo/

echo "✓ 已打包：$OUTPUT"
echo "  分享這個檔案給其他開發者，解壓縮後放到專案根目錄即可使用。"
