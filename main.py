import PySimpleGUI as sg
import os
import sys
import base64
from io import BytesIO
from PIL import Image

# 添加tools目录到Python路径
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

def load_svg_as_base64(svg_path):
    """将SVG文件转换为base64字符串"""
    with open(svg_path, 'r', encoding='utf-8') as f:
        svg_content = f.read()
    return base64.b64encode(svg_content.encode('utf-8')).decode('utf-8')

def main():
    # 设置中文字体支持
    sg.set_options(font=('SimHei', 10))
    
    # 定义主题
    sg.theme('LightGrey1')
    
    # 获取logo路径
    logo_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'logo.svg')
    
    # 创建布局 - 添加Logo图片
    layout = [
        [sg.Image(data=load_svg_as_base64(logo_path), size=(100, 100), key='-LOGO-')],
        [sg.Text('小明工具箱', font=('SimHei', 14, 'bold'), justification='center', size=(40, 1))],
        [sg.Text(' ', size=(1, 1))],  # 空白行
        [sg.Button('打开音频配置', size=(20, 2), key='-AUDIO_CONFIG-')],
        [sg.Text(' ', size=(1, 2))]
    ]
    
    # 创建窗口
    window = sg.Window('小明工具箱', layout, 
                      size=(400, 300), 
                      element_justification='center',
                      resizable=False)
    
    # 事件循环
    while True:
        event, values = window.read()
        
        # 处理事件
        if event == sg.WIN_CLOSED or event == '-EXIT-':
            break
        
        elif event == '-AUDIO_CONFIG-':
            # 动态导入音频配置模块以避免循环导入
            try:
                from tools.audio_config import open_audio_config
                open_audio_config()
            except ImportError as e:
                sg.popup_error(f'无法加载音频配置模块: {e}')
            except Exception as e:
                sg.popup_error(f'执行音频配置时出错: {e}')
    
    # 关闭窗口
    window.close()

if __name__ == '__main__':
    main()