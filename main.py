import os
import sys
import PySimpleGUI as sg

# 添加tools目录到Python路径
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

# 先尝试从本地导入PySimpleGUI
local_pysimplegui_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'PySimpleGUI-4.60.5')
if os.path.exists(local_pysimplegui_path):
    sys.path.insert(0, local_pysimplegui_path)
    import PySimpleGUI as sg

# 检查PySimpleGUI版本
print(f'使用的PySimpleGUI版本: {sg.version}')

# load_logo函数已删除，因为不再显示Logo

def main():
    # 设置中文字体支持
    sg.set_options(font=('SimHei', 10))
    
    # 定义主题
    sg.theme('LightGrey1')
    
    # 创建布局 - 不显示Logo
    layout = []
    
    # 添加其他元素
    layout.extend([
        [sg.Text('小明工具箱', font=('SimHei', 14, 'bold'), justification='center', size=(40, 1))],
        [sg.Text(' ', size=(1, 1))],  # 空白行
        [sg.Button('打开音频配置', size=(20, 2), key='-AUDIO_CONFIG-')],
        [sg.Text(' ', size=(1, 2))]
    ])
    
    # 创建窗口
    # 获取ico文件路径用于窗口图标，支持PyInstaller打包后的路径
    if getattr(sys, 'frozen', False):
        # 运行在打包后的EXE中
        base_path = os.path.dirname(sys.executable)
    else:
        # 运行在Python解释器中
        base_path = os.path.dirname(os.path.abspath(__file__))
    
    ico_path = os.path.join(base_path, 'logo.ico')
    window = sg.Window('小明工具箱', layout, 
                      size=(400, 300), 
                      element_justification='center',
                      resizable=False,
                      icon=ico_path if os.path.exists(ico_path) else None)
    
    # 事件循环
    while True:
        event, values = window.read()
        
        # 处理事件
        if event == sg.WIN_CLOSED or event == '-EXIT-':
            # 不需要清理临时文件，因为已经不使用Logo了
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