import subprocess
import os
import sys

def open_audio_config():
    """
    打开Windows音频配置面板
    使用多种方法尝试打开音频配置，确保兼容性
    """
    methods = [
        # 方法1: 使用control mmsys.cpl打开声音控制面板
        ['control', 'mmsys.cpl'],
        # 方法2: 使用rundll32命令打开声音控制面板
        ['rundll32', 'shell32.dll,Control_RunDLL', 'mmsys.cpl'],
        # 方法3: 使用PowerShell命令打开
        ['powershell', '-Command', 'Start-Process', 'mmsys.cpl']
    ]
    
    success = False
    error_message = ""
    
    # 尝试每一种方法
    for method in methods:
        try:
            # 使用subprocess调用命令，隐藏控制台窗口
            startupinfo = subprocess.STARTUPINFO()
            startupinfo.dwFlags |= subprocess.STARTF_USESHOWWINDOW
            
            process = subprocess.Popen(
                method,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                startupinfo=startupinfo
            )
            
            # 等待短暂时间检查是否成功启动
            try:
                process.wait(timeout=2)
            except subprocess.TimeoutExpired:
                # 超时通常意味着程序成功启动并正在运行
                success = True
                break
            
            # 检查退出码
            if process.returncode == 0:
                success = True
                break
        except Exception as e:
            error_message = str(e)
            continue
    
    # 如果所有方法都失败，返回错误信息
    if not success:
        raise Exception(f"无法打开音频配置面板。错误: {error_message}")

if __name__ == '__main__':
    # 测试函数
    try:
        open_audio_config()
        print("音频配置面板已打开")
    except Exception as e:
        print(f"错误: {e}")