# 小明工具箱 - 生成EXE文件脚本
# 此脚本自动执行PyInstaller打包过程，创建带图标的单一EXE文件

# 设置错误处理和进度显示
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "小明工具箱 - 生成EXE文件" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# 检查Python是否安装
try {
    $pythonVersion = python --version 2>&1
    Write-Host "已检测到Python: $pythonVersion"
} catch {
    Write-Host "错误: 未找到Python环境，请先安装Python" -ForegroundColor Red
    Read-Host "按Enter键退出..."
    exit 1
}

# 检查PyInstaller是否安装，如果没有则安装
try {
    $pyinstallerInfo = python -m pip show pyinstaller 2>&1
    if (-not $pyinstallerInfo) {
        throw "PyInstaller未安装"
    }
    Write-Host "已检测到PyInstaller"
} catch {
    Write-Host "正在安装PyInstaller..."
    try {
        python -m pip install pyinstaller
        Write-Host "PyInstaller安装成功"
    } catch {
        Write-Host "错误: 安装PyInstaller失败" -ForegroundColor Red
        Read-Host "按Enter键退出..."
        exit 1
    }
}

# 清理之前的构建文件
if (Test-Path "build") {
    Write-Host "清理之前的构建文件..."
    Remove-Item -Path "build" -Recurse -Force
}
if (Test-Path "dist") {
    Write-Host "清理之前的构建文件..."
    Remove-Item -Path "dist" -Recurse -Force
}

# 执行PyInstaller打包命令
Write-Host "开始生成EXE文件..."
Write-Host "请耐心等待，这可能需要一些时间..."
try {
    # 更新打包命令，确保正确包含logo文件
    python -m PyInstaller --onefile --windowed --icon=logo.ico --name "小明工具箱" --add-data "logo.ico;." main.py
    Write-Host "====================================" -ForegroundColor Green
    Write-Host "成功: EXE文件已生成！" -ForegroundColor Green
    Write-Host "文件位置: dist\main.exe" -ForegroundColor Green
    Write-Host "====================================" -ForegroundColor Green
} catch {
    Write-Host "错误: 生成EXE文件失败" -ForegroundColor Red
    Read-Host "按Enter键退出..."
    exit 1
}

# 询问是否打开dist文件夹
$openFolder = Read-Host "是否打开dist文件夹查看生成的EXE文件？(y/n)"
if ($openFolder.ToLower() -eq "y") {
    Start-Process "dist"
}

Read-Host "按Enter键退出..."