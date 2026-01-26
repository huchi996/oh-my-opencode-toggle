#!/bin/bash

echo "OhMyOpenCode Toggle Tool 卸载程序"
echo "================================"
echo

CONFIG_DIR="$HOME/.config/opencode"
LOCAL_BIN="/usr/local/bin"

echo "将要删除的文件和目录:"
echo "  $CONFIG_DIR/src/"
echo "  $CONFIG_DIR/omo"
echo "  $LOCAL_BIN/omo"
echo

read -p "确认卸载？(Y/N): " confirm
if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
    echo "已取消卸载"
    exit 0
fi

echo
echo "正在卸载..."

# 删除src目录
if [ -d "$CONFIG_DIR/src" ]; then
    rm -rf "$CONFIG_DIR/src"
    if [ $? -eq 0 ]; then
        echo "✓ 已删除 src 目录"
    else
        echo "✗ 删除 src 目录失败"
    fi
else
    echo "✓ src 目录不存在"
fi

# 删除omo包装脚本
if [ -f "$CONFIG_DIR/omo" ]; then
    rm -f "$CONFIG_DIR/omo"
    if [ $? -eq 0 ]; then
        echo "✓ 已删除 omo 包装脚本"
    else
        echo "✗ 删除 omo 包装脚本失败"
    fi
else
    echo "✓ omo 包装脚本不存在"
fi

# 删除全局命令
if [ -L "$LOCAL_BIN/omo" ]; then
    rm -f "$LOCAL_BIN/omo"
    if [ $? -eq 0 ]; then
        echo "✓ 已删除全局命令 omo"
    else
        echo "⚠  删除全局命令失败，请手动删除: sudo rm $LOCAL_BIN/omo"
    fi
elif [ -f "$LOCAL_BIN/omo" ]; then
    echo "⚠  检测到常规文件而非符号链接: $LOCAL_BIN/omo"
    read -p "是否删除此文件？(Y/N): " delete_file
    if [[ "$delete_file" =~ ^[Yy]$ ]]; then
        rm -f "$LOCAL_BIN/omo"
        echo "✓ 已删除全局命令 omo"
    else
        echo "✗ 跳过删除全局命令"
    fi
else
    echo "✓ 全局命令不存在"
fi

echo
echo "✅ 卸载完成！"
echo
