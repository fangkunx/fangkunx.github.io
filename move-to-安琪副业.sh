#!/bin/bash
cd /d/github.io/fangkunx.github.io/.claude/skills/quarkclouddrive

TARGET_FID="~1K5DyyFMzTcI0bHETlh1Up8Z6g49WHPAXRypAdAZfj4NkdJVaALWDmclsk-ysd7dXW-8U4Zglnd1s6PILRblWfg|RJO8dx0pep0"
JSONL="browse/browse-20261219-193217-d09a60.jsonl"

# 提取所有非"安琪-副业"文件夹的 FID（跳过第1行）
FIDS=$(tail -n +2 "$JSONL" | grep -o '"fid":"[^"]*"' | cut -d'"' -f4 | tr '\n' ' ')

echo "移动 $(echo $FIDS | wc -w) 个文件到 安琪-副业 目录..."
node scripts/quark-drive.cjs move $FIDS --target-fid "$TARGET_FID" --session-input "移动所有文件到安琪-副业目录" --session-id "1734605200-x7k9m2" 2>&1
