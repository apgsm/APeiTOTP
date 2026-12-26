@echo off
chcp 65001 >nul
cd /d "%~dp0"

title APei Git 自动上传工具

echo =====================================
echo       APei Git 自动上传工具
echo =====================================

echo.
echo [INFO] 正在拉取远程更新...
git pull --rebase origin main

if errorlevel 1 (
    echo.
    echo [ERROR] 拉取失败，请检查冲突！
    pause
    exit /b 1
)

echo.
echo [INFO] 正在暂存文件...
git add .

if errorlevel 1 goto error

echo.
echo [INFO] 正在提交...
git commit -m "Update"

if errorlevel 1 (
    git diff --cached --quiet
    if errorlevel 1 goto error
    echo [INFO] 没有新的提交内容。
)

echo.
echo [INFO] 正在推送...
git push origin main

if errorlevel 1 goto error

echo.
echo =====================================
echo          上传成功！
echo =====================================
pause
exit /b 0

:error
echo.
echo [ERROR] 上传失败！
pause
exit /b 1