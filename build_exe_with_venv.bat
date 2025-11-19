@echo off

REM 小明工具箱 - 使用虚拟环境生成EXE文件脚本
REM 此脚本使用Python虚拟环境来减小生成的EXE文件大小

echo ====================================
echo 小明工具箱 - 使用虚拟环境生成EXE文件
echo ====================================

REM 检查Python是否安装
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到Python环境，请先安装Python
    pause
    exit /b 1
)

REM 删除旧的虚拟环境（如果存在）
if exist venv (
    echo 删除旧的虚拟环境...
    rmdir /s /q venv
)

REM 创建新的虚拟环境
echo 创建新的虚拟环境...
python -m venv venv

REM 检查虚拟环境是否创建成功
if not exist venv\Scripts\activate.bat (
    echo 错误: 创建虚拟环境失败
    pause
    exit /b 1
)

REM 激活虚拟环境
echo 激活虚拟环境...
call venv\Scripts\activate.bat

REM 升级pip
echo 升级pip...
pip install --upgrade pip

REM 安装项目依赖
echo 安装项目依赖...
pip install -r requirements.txt

REM 安装PyInstaller
echo 安装PyInstaller...
pip install pyinstaller

REM 清理之前的构建文件
if exist build (
    echo 清理之前的构建文件...
    rmdir /s /q build
)
if exist dist (
    rmdir /s /q dist
)

REM 执行PyInstaller打包命令
echo 开始生成EXE文件（使用虚拟环境，将更小）...
echo 请耐心等待，这可能需要一些时间...
REM 更新打包命令，确保正确包含logo文件
pyinstaller --onefile --windowed --icon=logo.ico --name "小明工具箱" --add-data "logo.ico;." main.py

if %errorlevel% neq 0 (
    echo 错误: 生成EXE文件失败
    deactivate
    pause
    exit /b 1
)

REM 退出虚拟环境
deactivate

echo ====================================
echo 成功: EXE文件已生成！
echo 文件位置: dist\main.exe
echo 使用虚拟环境减小了EXE文件大小
echo ====================================

REM 询问是否打开dist文件夹
set /p openFolder="是否打开dist文件夹查看生成的EXE文件？(y/n): "
if /i "%openFolder%" equ "y" (
    start dist
)

REM 询问是否删除虚拟环境（可选，节省磁盘空间）
set /p delVenv="是否删除临时虚拟环境？(y/n): "
if /i "%delVenv%" equ "y" (
    echo 删除虚拟环境...
    rmdir /s /q venv
    echo 虚拟环境已删除
)

pause