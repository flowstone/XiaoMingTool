@echo off

REM 小明工具箱 - 生成EXE文件脚本
REM 此脚本自动执行PyInstaller打包过程，创建带图标的单一EXE文件

echo ====================================
echo 小明工具箱 - 生成EXE文件
echo ====================================

REM 检查Python是否安装
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到Python环境，请先安装Python
    pause
    exit /b 1
)

REM 检查PyInstaller是否安装，如果没有则安装
python -m pip show pyinstaller >nul 2>&1
if %errorlevel% neq 0 (
    echo 正在安装PyInstaller...
    python -m pip install pyinstaller
    if %errorlevel% neq 0 (
        echo 错误: 安装PyInstaller失败
        pause
        exit /b 1
    )
)

REM 清理之前的构建文件
if exist build (
    echo 清理之前的构建文件...
    rmdir /s /q build
)
if exist dist (
    rmdir /s /q dist
)

REM 执行PyInstaller打包命令
echo 开始生成EXE文件...
echo 请耐心等待，这可能需要一些时间...
REM 更新打包命令，确保正确包含logo文件
python -m PyInstaller --onefile --windowed --icon=logo.ico --name "小明工具箱" --add-data "logo.ico;." main.py

if %errorlevel% neq 0 (
    echo 错误: 生成EXE文件失败
    pause
    exit /b 1
)

echo ====================================
echo 成功: EXE文件已生成！
echo 文件位置: dist\main.exe
echo ====================================

REM 询问是否打开dist文件夹
set /p openFolder="是否打开dist文件夹查看生成的EXE文件？(y/n): "
if /i "%openFolder%" equ "y" (
    start dist
)

pause