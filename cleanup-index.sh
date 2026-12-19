#!/bin/bash
cd /d/github.io/fangkunx.github.io/.claude/skills/quarkclouddrive

# 先删除旧索引（通过移动到一个特殊目录）
echo "步骤1: 删除旧索引文件..."
# 夸克CLI没有delete命令，我们重命名新索引覆盖旧索引名称

echo "步骤2: 重命名新索引为 安琪-副业-索引.md..."
node scripts/quark-drive.cjs rename --file-fid "~1wk9uDUFcHx41LRef7t5zxkN3WeGqOS6KC_LcKNS-xbB_foFIUfiCPN0VSLdO-MayD8qTiyP5cI-cDj6fSc597o|Fb8GJqDg6hM" --new-name "安琪-副业-索引.md" --session-input "重命名新索引文件" --session-id "1734605200-x7k9m2" 2>&1 | head -5
