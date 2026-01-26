@echo off
setlocal enabledelayedexpansion

echo OhMyOpenCode Toggle Tool 卸载程序
echo ================================
echo.

set "TARGET_DIR=%USERPROFILE%\.config\opencode"
set "LOCAL_BIN=%USERPROFILE%\bin"

echo 将要删除的文件和目录:
echo   %TARGET_DIR%\src\
echo   %TARGET_DIR%\omo.bat
echo   %LOCAL_BIN%\omo.cmd
echo.

set /p CONFIRM="确认卸载？(Y/N): "
if /i not "%CONFIRM%"=="Y" (
    echo 已取消卸载
    pause
    exit /b 0
)

echo.
echo 正在卸载...

:: 删除src目录
if exist "%TARGET_DIR%\src" (
    rmdir /s /q "%TARGET_DIR%\src"
    if errorlevel 1 (
        echo ✓ 已删除 src 目录
    ) else (
        echo ✗ 删除 src 目录失败
    )
) else (
    echo ✓ src 目录不存在
)

:: 删除omo.bat文件
if exist "%TARGET_DIR%\omo.bat" (
    del /q "%TARGET_DIR%\omo.bat"
    if errorlevel 1 (
        echo ✓ 已删除 omo.bat 文件
    ) else (
        echo ✗ 删除 omo.bat 文件失败
    )
) else (
    echo ✓ omo.bat 文件不存在
)

:: 删除全局命令
if exist "%LOCAL_BIN%\omo.cmd" (
    del /q "%LOCAL_BIN%\omo.cmd"
    if errorlevel 1 (
        echo ✓ 已删除全局命令 omo.cmd
    ) else (
        echo ✗ 删除全局命令失败
    )
) else (
    echo ✓ 全局命令不存在
)

:: 清理PATH环境变量
echo.
echo 正在清理PATH环境变量...
for /f "skip=2 tokens=2*" %%A in ('reg query "HKCU\Environment" /v PATH 2^>nul') do set "OLD_PATH=%%B"
if defined OLD_PATH (
    echo !OLD_PATH! | find /i "%LOCAL_BIN%" >nul 2>&1
    if not errorlevel 1 (
        set "NEW_PATH=!OLD_PATH:%LOCAL_BIN%;=!"
        set "NEW_PATH=!NEW_PATH;%LOCAL_BIN%=%LOCAL_BIN%!"
        reg add "HKCU\Environment" /v PATH /t REG_EXPAND_SZ /d "!NEW_PATH!" /f >nul 2>&1
        if errorlevel 1 (
            echo ✓ 已从PATH移除 %LOCAL_BIN%
        ) else (
            echo ⚠ 清理PATH失败，请手动从用户环境变量中删除: %LOCAL_BIN%
        )
    ) else (
        echo ✓ PATH中未包含安装目录
    )
)

echo.
echo ✅ 卸载完成！
echo.
echo 注意: 请重启命令行窗口使环境变量更改生效
echo.
pause
