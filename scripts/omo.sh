#!/bin/bash

# 获取脚本所在目录
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# 切换到src目录并执行
cd "$SCRIPT_DIR/../src"
node omo-toggle.js "$@"
