@echo off
setlocal enabledelayedexpansion

echo OhMyOpenCode Toggle Tool 安装程序
echo ================================

set "INSTALL_DIR=%~dp0"
set "TARGET_DIR=%USERPROFILE%\.config\opencode"
set "LOCAL_BIN=%USERPROFILE%\bin"

echo 安装目录: %TARGET_DIR%
echo.

:: 检查Node.js是否安装
where node >nul 2>&1
if errorlevel 1 (
    echo 错误: 未检测到 Node.js
    echo 请先安装 Node.js: https://nodejs.org/
    pause
    exit /b 1
)

:: 检查目标目录是否存在
if not exist "%TARGET_DIR%" (
    echo 错误: 找不到 OpenCode 配置目录: %TARGET_DIR%
    echo 请确保已正确安装 OpenCode。
    pause
    exit /b 1
)

:: 复制文件
echo 正在复制文件...
xcopy "%INSTALL_DIR%..\src" "%TARGET_DIR%src\" /E /Y /I >nul
if errorlevel 1 (
    echo 错误: 复制 src 目录失败。
    pause
    exit /b 1
)
echo ✓ 已复制 src 目录

:: 复制omo.bat文件
copy "%INSTALL_DIR%omo.bat" "%TARGET_DIR%\" >nul
if errorlevel 1 (
    echo 错误: 复制 omo.bat 失败。
    pause
    exit /b 1
)
echo ✓ 已复制 omo.bat

:: 创建本地bin目录
if not exist "%LOCAL_BIN%" (
    mkdir "%LOCAL_BIN%"
)

:: 创建全局命令包装器
echo @echo off > "%LOCAL_BIN%\omo.cmd"
echo call "%TARGET_DIR%\omo.bat" %%* >> "%LOCAL_BIN%\omo.cmd"
echo ✓ 已创建全局命令: %LOCAL_BIN%\omo.cmd

:: 添加到PATH（临时）
set "PATH=%LOCAL_BIN%;%PATH%"

:: 添加到PATH（永久）
echo.
echo 正在添加全局命令到系统PATH...
set "NEED_ADD_PATH=1"
for /f "skip=2 tokens=2,*" %%A in ('reg query "HKCU\Environment" /v PATH 2^>nul') do (
    set "OLD_PATH=%%B"
    echo !OLD_PATH! | find /i "%LOCAL_BIN%" >nul 2>&1
    if not errorlevel 1 set "NEED_ADD_PATH=0"
)
if "%NEED_ADD_PATH%"=="1" (
    if defined OLD_PATH (
        reg add "HKCU\Environment" /v PATH /t REG_EXPAND_SZ /d "%LOCAL_BIN%;%OLD_PATH%" /f >nul 2>&1
    ) else (
        reg add "HKCU\Environment" /v PATH /t REG_EXPAND_SZ /d "%LOCAL_BIN%" /f >nul 2>&1
    )
)
echo ✓ 已添加到用户PATH环境变量

echo.
echo ✅ 安装完成！
echo.
echo 使用方法:
echo   omo status          # 查看当前状态
echo   omo on              # 启用 OhMyOpenCode
echo   omo off             # 禁用 OhMyOpenCode
echo.
echo 注意:
echo   1. 需要重启命令行窗口或执行以下命令使PATH生效:
echo      refreshenv
echo   2. 需要重启 OpenCode 才能使更改生效
echo.
pause
