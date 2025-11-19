# 小明工具箱

小明工具箱是一个简洁实用的桌面工具集合，提供音频配置等常用功能，帮助用户更方便地管理和配置系统设置。

## 功能特性

- 🎵 **音频配置管理** - 快速访问和配置系统音频设置
- 🎨 **友好的用户界面** - 简洁直观的操作界面，易于使用
- 📦 **独立可执行文件** - 无需安装Python环境，直接运行
- 🖼️ **自定义Logo** - 个性化应用图标，美观识别

## 安装说明

### 方法一：直接运行已编译的可执行文件

1. 在项目的 `dist` 目录下找到 `main.exe` 文件
2. 双击运行即可使用

### 方法二：从源代码运行

1. 确保已安装 Python 3.7 或更高版本
2. 克隆或下载本仓库
3. 安装依赖：
   ```
   pip install -r requirements.txt
   ```
4. 运行应用：
   ```
   python main.py
   ```

## 开发指南

### 项目结构

```
XiaoMingTool/
├── main.py                 # 主程序入口
├── requirements.txt        # 项目依赖
├── logo.svg                # 应用Logo (SVG格式)
├── logo.ico                # 应用图标 (ICO格式)
├── convert_svg_to_ico.py   # SVG转ICO工具脚本
└── tools/                  # 工具模块目录
    ├── __init__.py
    └── audio_config.py     # 音频配置功能模块
```

### 添加新功能

1. 在 `tools` 目录下创建新的功能模块文件
2. 在主界面 `main.py` 中添加相应的按钮和事件处理
3. 确保功能模块能够被正确导入和调用

### 打包应用

使用 PyInstaller 打包应用为单个可执行文件：

```
python convert_svg_to_ico.py  # 确保有最新的图标\pyinstaller --onefile --windowed --icon=logo.ico main.py
```

打包后的可执行文件将位于 `dist` 目录中。

## 技术栈

- **Python 3.x** - 主要开发语言
- **PySimpleGUI** - GUI界面库
- **PyInstaller** - 应用打包工具
- **Pillow** - 图像处理库

## 许可证

本项目采用 MIT 许可证。

## 贡献

欢迎提交问题和功能请求，以及通过 Pull Request 贡献代码。