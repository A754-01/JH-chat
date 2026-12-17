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
echo [1/4] 合并分卷...
if exist "JH chat 1.0.01.zip" del /q "JH chat 1.0.01.zip"
copy /b "JH chat 1.0.01.zip.001"+"JH chat 1.0.01.zip.002" "JH chat 1.0.01.zip" >nul
if not exist "JH chat 1.0.01.zip" goto failed
echo [2/4] 解压...
if exist "_unpack" rmdir /s /q "_unpack"
mkdir "_unpack"
tar -xf "JH chat 1.0.01.zip" -C "_unpack"
if not exist "_unpack" goto failed
echo [3/4] 整理目录...
if exist "JH chat 1.0.01" rmdir /s /q "JH chat 1.0.01"
if exist "_unpack\JH chat 免登录\JH chat.exe" (
  move "_unpack\JH chat 免登录" "JH chat 1.0.01" >nul
) else (
  move "_unpack" "JH chat 1.0.01" >nul
)
if exist "_unpack" rmdir /s /q "_unpack"
if not exist "JH chat 1.0.01\JH chat.exe" goto failed
echo [4/4] 完成，正在打开目录...
start "" "JH chat 1.0.01"
echo.
echo 安装完成：JH chat 1.0.01\JH chat.exe
echo 提示：下次可以直接下载安装器 JH-chat-1.0.01-setup.exe，一步装好。
pause
exit /b 0
:missing
echo 缺少分卷文件，请把 .001 和 .002 与本脚本放在同一个文件夹。
pause
exit /b 1
:failed
echo 合并或解压失败，请检查磁盘空间后重试。
pause
exit /b 1