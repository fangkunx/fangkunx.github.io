#!/bin/bash
cd /d/github.io/fangkunx.github.io/.claude/skills/quarkclouddrive

# 目标目录 FID
TARGET="~1aZiy47yON8UUO77i_of1JlU4LxIPdh3gqVo-pQFyCMaE90jDe2FTQ2t4AB8j4XCfXjDqQNaFB3vLoxxuGvOqpI|6BMvFVfcXLY"

# 读取散文件 FID
FIDS=$(cat /tmp/scattered_files.txt | tr '\n' ' ')

echo "移动 26 个散文件到 安琪-副业/文件 目录..."
node scripts/quark-drive.cjs move $FIDS --target-fid "$TARGET" --session-input "移动散文件到文件目录" --session-id "1734605200-x7k9m2" 2>&1 | head -20
