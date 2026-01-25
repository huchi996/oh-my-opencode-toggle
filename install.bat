@echo off
setlocal enabledelayedexpansion

echo OhMyOpenCode Toggle Tool 安装程序
echo ================================

set "INSTALL_DIR=%~dp0"
set "TARGET_DIR=%USERPROFILE%\.config\opencode"

echo 安装目录: %TARGET_DIR%
echo.

:: 检查目标目录是否存在
if not exist "%TARGET_DIR%" (
    echo 错误: 找不到 OpenCode 配置目录: %TARGET_DIR%
    echo 请确保已正确安装 OpenCode。
    pause
    exit /b 1
)

:: 复制文件
echo 正在复制文件...
xcopy "%INSTALL_DIR%omo-toggle" "%TARGET_DIR%omo-toggle\" /E /Y /I >nul
copy "%INSTALL_DIR%omo.bat" "%TARGET_DIR%\" >nul

if errorlevel 1 (
    echo 错误: 复制文件失败。
    pause
    exit /b 1
)

echo.
echo ✅ 安装完成！
echo.
echo 使用方法:
echo   cd /d "%TARGET_DIR%"
echo   omo status
echo   omo on
echo   omo off
echo.
echo 注意: 需要重启 OpenCode 才能使更改生效。
echo.
pause