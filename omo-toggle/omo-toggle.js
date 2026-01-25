#!/usr/bin/env node

const fs = require('fs');
const path = require('path');

const configPath = path.join(__dirname, '..', 'opencode.json');

// 读取配置文件作为文本
let configText;
try {
  configText = fs.readFileSync(configPath, 'utf8');
} catch (error) {
  console.error('无法读取配置文件:', error.message);
  process.exit(1);
}

// 获取命令行参数
const command = process.argv[2];

switch (command) {
  case 'on':
  case 'enable':
    // 启用：将 //"oh-my-opencode" 替换为 "oh-my-opencode"
    configText = configText.replace('    //"oh-my-opencode"', '    "oh-my-opencode"');
    console.log('✅ OhMyOpenCode 已启用');
    break;
    
  case 'off':
  case 'disable':
    // 禁用：将 "oh-my-opencode" 替换为 //"oh-my-opencode"
    configText = configText.replace('    "oh-my-opencode"', '    //"oh-my-opencode"');
    console.log('❌ OhMyOpenCode 已禁用');
    break;
    
  case 'status':
    // 检查状态
    const isEnabled = configText.includes('    "oh-my-opencode"') && !configText.includes('    //"oh-my-opencode"');
    const status = isEnabled ? '已启用' : '已禁用';
    console.log(`OhMyOpenCode 状态: ${status}`);
    process.exit(0);
    
  default:
    console.log('用法:');
    console.log('  node omo-toggle.js on/enable   - 启用 OhMyOpenCode');
    console.log('  node omo-toggle.js off/disable  - 禁用 OhMyOpenCode');
    console.log('  node omo-toggle.js status       - 查看当前状态');
    process.exit(1);
}

// 写入配置文件
try {
  fs.writeFileSync(configPath, configText, 'utf8');
  console.log('配置已更新，请重启 OpenCode 以使更改生效');
} catch (error) {
  console.error('无法写入配置文件:', error.message);
  process.exit(1);
}