@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
echo ============================================
echo  JH chat 1.0.01 安装包合并工具
echo ============================================
echo.
if not exist "JH chat 1.0.01.zip.001" goto missing
if not exist "JH chat 1.0.01.zip.002" goto missing
echo [1/3] 正在合并分卷...
if exist "JH chat 1.0.01.zip" del /q "JH chat 1.0.01.zip"
copy /b "JH chat 1.0.01.zip.001"+"JH chat 1.0.01.zip.002" "JH chat 1.0.01.zip" >nul
if not exist "JH chat 1.0.01.zip" goto failed
echo [2/3] 正在解压...
if exist "JH chat 1.0.01" rmdir /s /q "JH chat 1.0.01"
powershell -NoProfile -Command "Expand-Archive -LiteralPath 'JH chat 1.0.01.zip' -DestinationPath 'JH chat 1.0.01' -Force"
if not exist "JH chat 1.0.01\JH chat.exe" goto failed
echo [3/3] 完成，正在打开目录...
start "" "JH chat 1.0.01"
echo.
echo 解压完成：JH chat 1.0.01\JH chat.exe
pause
exit /b 0
:missing
echo 缺少分卷文件，请确认 .001 和 .002 与本脚本在同一个文件夹。
pause
exit /b 1
:failed
echo 合并或解压失败，请检查磁盘空间。
pause
exit /b 1