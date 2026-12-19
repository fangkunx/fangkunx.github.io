#!/bin/bash
cd /d/github.io/fangkunx.github.io/.claude/skills/quarkclouddrive
PARENT_FID="78fe85987fee442fa7de74247f032e0d"

URLS=(
"https://pan.quark.cn/s/d85bcc7de11e"
"https://pan.quark.cn/s/0c0b51f567d1"
"https://pan.quark.cn/s/4b50f932512a"
"https://pan.quark.cn/s/d2231cc5fa93"
"https://pan.quark.cn/s/3ed88ed768c7"
"https://pan.quark.cn/s/6b476c868ce7"
"https://pan.quark.cn/s/dffe0f6012a1"
"https://pan.quark.cn/s/fd9d9d63a00f"
"https://pan.quark.cn/s/ec659262db64"
"https://pan.quark.cn/s/dc82f0ea97f6"
"https://pan.quark.cn/s/3f4516ae05d1"
"https://pan.quark.cn/s/d5976eff00b4"
"https://pan.quark.cn/s/9d2e5140ebdf"
"https://pan.quark.cn/s/ab41e8556bd0"
"https://pan.quark.cn/s/91b608168bf5"
"https://pan.quark.cn/s/563fdaedd6c5"
"https://pan.quark.cn/s/72dee465b4f5"
"https://pan.quark.cn/s/14edeb7e816a"
"https://pan.quark.cn/s/07b60bd56af7"
"https://pan.quark.cn/s/57cf43b35269"
"https://pan.quark.cn/s/ee7aa4717df9"
"https://pan.quark.cn/s/c58b6abe0fc8"
"https://pan.quark.cn/s/173588215616"
"https://pan.quark.cn/s/42e4ad0aefef"
"https://pan.quark.cn/s/3e585d6ce063"
"https://pan.quark.cn/s/7fe945084701"
"https://pan.quark.cn/s/fbd6f4160fc7"
"https://pan.quark.cn/s/1530043d3daf"
"https://pan.quark.cn/s/a305adfd7f0c"
"https://pan.quark.cn/s/7b8cadb77857"
"https://pan.quark.cn/s/e5abfd1c18ff"
"https://pan.quark.cn/s/a3eb5b89ab31"
"https://pan.quark.cn/s/8683631e04fa"
"https://pan.quark.cn/s/3cabc4cde006"
"https://pan.quark.cn/s/c04d8553a041"
"https://pan.quark.cn/s/26d88189314f"
"https://pan.quark.cn/s/564104c3f5c2"
"https://pan.quark.cn/s/827e560ca429"
"https://pan.quark.cn/s/ef048601ddec"
"https://pan.quark.cn/s/cda76cec14e8"
"https://pan.quark.cn/s/28c4044abe8e"
"https://pan.quark.cn/s/709331c6f9ac"
"https://pan.quark.cn/s/2d6f6bc42180"
"https://pan.quark.cn/s/312b581f2cb5"
"https://pan.quark.cn/s/ca29aa215319"
"https://pan.quark.cn/s/4b1c580fc644"
"https://pan.quark.cn/s/b4284baed17d"
"https://pan.quark.cn/s/dabbe211d273"
"https://pan.quark.cn/s/40cba5fa3952"
"https://pan.quark.cn/s/d82354d6c35b"
"https://pan.quark.cn/s/26edc60382f1"
"https://pan.quark.cn/s/2368ba9f1969"
"https://pan.quark.cn/s/dd32a8ca5dde"
"https://pan.quark.cn/s/bf47b10bf37d"
"https://pan.quark.cn/s/a8a135cf0a86"
"https://pan.quark.cn/s/c20261d1ee34"
"https://pan.quark.cn/s/36b51e92e704"
"https://pan.quark.cn/s/a8d6cb148879"
)

echo "开始转存 ${#URLS[@]} 个链接..."
SUCCESS=0
FAIL=0
FAILED_URLS=""

for url in "${URLS[@]}"; do
  echo "转存: $url"
  OUTPUT=$(node scripts/quark-drive.cjs saveas --url "$url" --to-pdir-fid "$PARENT_FID" --session-input "批量转存副业资源" --session-id "1734605200-x7k9m2" 2>&1)
  CODE=$(echo "$OUTPUT" | grep -o '"code":[0-9-]*' | head -1 | cut -d: -f2)

  if [ "$CODE" = "0" ]; then
    echo "  ✅ 成功"
    ((SUCCESS++))
  else
    echo "  ❌ 失败: $CODE"
    ((FAIL++))
    FAILED_URLS="$FAILED_URLS\n$url"
  fi
  sleep 1
done

echo ""
echo "========================="
echo "✅ 成功: $SUCCESS"
echo "❌ 失败: $FAIL"
echo "总计: ${#URLS[@]}"

if [ $FAIL -gt 0 ]; then
  echo ""
  echo "失败的链接:"
  echo -e "$FAILED_URLS"
fi
