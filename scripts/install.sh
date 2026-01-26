#!/bin/bash

echo "OhMyOpenCode Toggle Tool 安装程序"
echo "==============================="
echo

# 获取脚本所在目录
INSTALL_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# 检测操作系统
OS=$(uname -s)
if [[ "$OS" == "Darwin" ]]; then
    TARGET_DIR="$HOME/.config/opencode"
    PLATFORM="macOS"
elif [[ "$OS" == "Linux" ]]; then
    TARGET_DIR="$HOME/.config/opencode"
    PLATFORM="Linux"
else
    echo "错误: 不支持的操作系统: $OS"
    echo "仅支持 macOS 和 Linux"
    exit 1
fi

echo "检测到平台: $PLATFORM"
echo "安装目录: $TARGET_DIR"
echo

# 检查配置目录是否存在
if [ ! -d "$TARGET_DIR" ]; then
    echo "错误: 找不到 OpenCode 配置目录: $TARGET_DIR"
    echo "请确保已正确安装 OpenCode"
    exit 1
fi

# 检查Node.js是否安装
if ! command -v node &> /dev/null; then
    echo "错误: 未检测到 Node.js"
    echo "请先安装 Node.js: https://nodejs.org/"
    exit 1
fi

# 复制文件
echo "正在复制文件..."
if [ -d "$INSTALL_DIR/../src" ]; then
    cp -r "$INSTALL_DIR/../src" "$TARGET_DIR/"
    echo "✓ 已复制 src 目录"
else
    echo "警告: 未找到 src 目录"
fi

if [ -f "$INSTALL_DIR/omo.sh" ]; then
    cp "$INSTALL_DIR/omo.sh" "$TARGET_DIR/omo"
    chmod +x "$TARGET_DIR/omo"
    echo "✓ 已复制 omo.sh 包装脚本"
fi

# 创建全局命令链接
echo
echo "正在创建全局命令..."
GLOBAL_BIN="/usr/local/bin"

# 检查是否有权限写入全局bin目录
if [ -w "$GLOBAL_BIN" ] || mkdir -p "$GLOBAL_BIN" 2>/dev/null; then
    ln -sf "$TARGET_DIR/omo" "$GLOBAL_BIN/omo" 2>/dev/null
    chmod +x "$GLOBAL_BIN/omo"
    echo "✓ 已创建全局命令: omo"
else
    echo
    echo "⚠️  需要管理员权限来创建全局命令"
    echo "请运行以下命令:"
    echo "  sudo ln -sf $TARGET_DIR/omo $GLOBAL_BIN/omo"
    echo "  sudo chmod +x $GLOBAL_BIN/omo"
fi

echo
echo "✅ 安装完成！"
echo
echo "使用方法:"
echo "  omo status          # 查看当前状态"
echo "  omo on              # 启用 OhMyOpenCode"
echo "  omo off             # 禁用 OhMyOpenCode"
echo
echo "注意: 需要重启 OpenCode 才能使更改生效"
echo
