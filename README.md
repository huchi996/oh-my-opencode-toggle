# GitHub 发布说明

## 项目发布步骤

1. **准备项目文件**
   ```bash
   # 创建新目录
   mkdir oh-my-opencode-toggle
   cd oh-my-opencode-toggle
   
   # 复制必要文件
   cp -r omo-toggle/ .
   cp omo.bat .
   cp config.example.json .
   cp install.bat .
   cp github-package.json package.json
   cp .gitignore .
   ```

2. **初始化 Git 仓库**
   ```bash
   git init
   git add .
   git commit -m "Initial release: OhMyOpenCode Toggle Tool v1.0.0"
   ```

3. **创建 GitHub 仓库**
   - 访问 https://github.com/new
   - 仓库名: `oh-my-opencode-toggle`
   - 描述: `A command-line tool for toggling OhMyOpenCode plugin status`
   - 选择 Public
   - 添加 README.md
   - 选择 MIT License

4. **推送到 GitHub**
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/oh-my-opencode-toggle.git
   git branch -M main
   git push -u origin main
   ```

5. **创建 Release**
   - 访问 GitHub 仓库的 Releases 页面
   - 点击 "Create a new release"
   - 标签: `v1.0.0`
   - 标题: `OhMyOpenCode Toggle Tool v1.0.0`
   - 发布说明见下方

## Release v1.0.0 说明

### 🎉 首次发布

OhMyOpenCode Toggle Tool 是一个简单的命令行工具，用于在 OhMyOpenCode 插件的启用和禁用状态之间切换。

### ✨ 特性

- 🔄 简单的命令行开关（`omo on/off/status`）
- ⚡ 即时状态检查
- 🗂️ 清晰的目录结构
- 💻 跨平台支持（Windows 批处理 + Node.js）
- 📦 自动安装脚本

### 🚀 安装方法

#### 方法1: 手动安装
1. 下载项目文件
2. 运行 `install.bat`
3. 在 OpenCode 配置目录中使用 `omo` 命令

#### 方法2: 直接复制
1. 将 `omo-toggle/` 目录复制到你的 OpenCode 配置目录
2. 将 `omo.bat` 复制到配置目录根目录
3. 使用命令行工具

### 📖 使用说明

```bash
# 查看当前状态
omo status

# 启用 OhMyOpenCode
omo on

# 禁用 OhMyOpenCode
omo off
```

### ⚠️ 注意事项

- 需要重启 OpenCode 才能使更改生效
- 需要安装 Node.js
- 需要有修改配置文件的权限

### 🤝 贡献

欢迎提交 Issue 和 Pull Request！

---

## 项目结构

```
oh-my-opencode-toggle/
├── README.md                 # 项目说明
├── LICENSE                   # MIT 许可证
├── .gitignore               # Git 忽略文件
├── package.json             # Node.js 包配置
├── config.example.json      # 示例配置文件
├── install.bat              # Windows 安装脚本
├── omo.bat                  # 根目录快捷方式
└── omo-toggle/              # 工具目录
    ├── omo-toggle.js        # Node.js 核心脚本
    ├── omo.bat             # 本地批处理脚本
    └── README.md           # 工具详细说明
```