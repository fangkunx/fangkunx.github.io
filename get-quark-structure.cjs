#!/usr/bin/env node
const { execSync } = require('child_process');

const SHARE_URL = 'https://pan.quark.cn/s/4b25f2f43048';
const SESSION_ID = '1734605200-x7k9m2';
const ROOT_FID = '9ee316c0f6f74b5bbe8f4c1f7999738a';

function exec(cmd) {
  try {
    const result = execSync(cmd, { encoding: 'utf8', maxBuffer: 10 * 1024 * 1024 });
    return JSON.parse(result);
  } catch (e) {
    return null;
  }
}

function getFiles(parentFid) {
  const cmd = `node scripts/quark-drive.cjs share-detail --url "${SHARE_URL}" --pdir-fid "${parentFid}" --size 100 --session-input "获取目录结构" --session-id "${SESSION_ID}"`;
  const result = exec(cmd);
  if (result && result.code === 0 && result.data.files) {
    return result.data.files;
  }
  return [];
}

console.log('获取一级目录...');
const level1 = getFiles(ROOT_FID);
console.log(`找到 ${level1.length} 个一级目录\n`);

const structure = [];

for (const l1 of level1) {
  if (l1.file_type === '0') { // 只处理文件夹
    console.log(`处理一级目录: ${l1.filename}`);
    const l1Item = { name: l1.filename, fid: l1.fid, children: [] };

    // 获取二级目录
    const level2 = getFiles(l1.fid);
    for (const l2 of level2) {
      if (l2.file_type === '0') {
        const l2Item = { name: l2.filename, fid: l2.fid, children: [] };

        // 获取三级目录
        const level3 = getFiles(l2.fid);
        for (const l3 of level3) {
          l2Item.children.push({
            name: l3.filename,
            type: l3.file_type === '0' ? 'folder' : 'file',
            size: l3.size
          });
        }

        l1Item.children.push(l2Item);
      } else {
        l1Item.children.push({
          name: l2.filename,
          type: 'file',
          size: l2.size
        });
      }
    }

    structure.push(l1Item);
  }
}

// 输出为 JSON
const fs = require('fs');
fs.writeFileSync('/tmp/quark-structure.json', JSON.stringify(structure, null, 2));
console.log('\n目录结构已保存到 /tmp/quark-structure.json');
console.log(`共处理 ${structure.length} 个一级目录`);
