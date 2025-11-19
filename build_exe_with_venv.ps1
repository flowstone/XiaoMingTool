# 小明工具箱 - 使用虚拟环境生成EXE文件脚本
# 此脚本使用Python虚拟环境来减小生成的EXE文件大小

# 设置错误处理和进度显示
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "小明工具箱 - 使用虚拟环境生成EXE文件" -ForegroundColor Cyan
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

# 删除旧的虚拟环境（如果存在）
if (Test-Path "venv") {
    Write-Host "删除旧的虚拟环境..."
    Remove-Item -Path "venv" -Recurse -Force
}

# 创建新的虚拟环境
Write-Host "创建新的虚拟环境..."
try {
    python -m venv venv
    Write-Host "虚拟环境创建成功"
} catch {
    Write-Host "错误: 创建虚拟环境失败" -ForegroundColor Red
    Read-Host "按Enter键退出..."
    exit 1
}

# 检查虚拟环境是否创建成功
if (-not (Test-Path "venv\Scripts\Activate.ps1")) {
    Write-Host "错误: 虚拟环境创建不完整" -ForegroundColor Red
    Read-Host "按Enter键退出..."
    exit 1
}

# 激活虚拟环境
Write-Host "激活虚拟环境..."
try {
    # 在PowerShell中激活虚拟环境
    .\venv\Scripts\Activate.ps1
    Write-Host "虚拟环境已激活"
} catch {
    Write-Host "错误: 激活虚拟环境失败" -ForegroundColor Red
    Read-Host "按Enter键退出..."
    exit 1
}

# 升级pip
Write-Host "升级pip..."
try {
    pip install --upgrade pip
    Write-Host "pip升级成功"
} catch {
    Write-Host "错误: 升级pip失败" -ForegroundColor Red
    deactivate
    Read-Host "按Enter键退出..."
    exit 1
}

# 安装项目依赖
Write-Host "安装项目依赖..."
try {
    pip install -r requirements.txt
    Write-Host "项目依赖安装成功"
} catch {
    Write-Host "错误: 安装项目依赖失败" -ForegroundColor Red
    deactivate
    Read-Host "按Enter键退出..."
    exit 1
}

# 安装PyInstaller
Write-Host "安装PyInstaller..."
try {
    pip install pyinstaller
    Write-Host "PyInstaller安装成功"
} catch {
    Write-Host "错误: 安装PyInstaller失败" -ForegroundColor Red
    deactivate
    Read-Host "按Enter键退出..."
    exit 1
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
Write-Host "开始生成EXE文件（使用虚拟环境，将更小）..."
Write-Host "请耐心等待，这可能需要一些时间..."
try {
    # 更新打包命令，确保正确包含logo文件
    pyinstaller --onefile --windowed --icon=logo.ico --name "小明工具箱" --add-data "logo.ico;." main.py
    Write-Host "====================================" -ForegroundColor Green
    Write-Host "成功: EXE文件已生成！" -ForegroundColor Green
    Write-Host "文件位置: dist\main.exe" -ForegroundColor Green
    Write-Host "使用虚拟环境减小了EXE文件大小" -ForegroundColor Green
    Write-Host "====================================" -ForegroundColor Green
} catch {
    Write-Host "错误: 生成EXE文件失败" -ForegroundColor Red
    deactivate
    Read-Host "按Enter键退出..."
    exit 1
}

# 退出虚拟环境
try {
    deactivate
    Write-Host "虚拟环境已退出"
} catch {
    # 忽略deactivate命令可能的错误
}

# 询问是否打开dist文件夹
$openFolder = Read-Host "是否打开dist文件夹查看生成的EXE文件？(y/n)"
if ($openFolder.ToLower() -eq "y") {
    Start-Process "dist"
}

# 询问是否删除虚拟环境（可选，节省磁盘空间）
$delVenv = Read-Host "是否删除临时虚拟环境？(y/n)"
if ($delVenv.ToLower() -eq "y") {
    Write-Host "删除虚拟环境..."
    Remove-Item -Path "venv" -Recurse -Force
    Write-Host "虚拟环境已删除"
}

Read-Host "按Enter键退出..."