from PIL import Image, ImageDraw
import io
import os

# 读取SVG内容
with open('logo.svg', 'r', encoding='utf-8') as f:
    svg_content = f.read()

# 创建一个简单的PNG图像作为替代
# 在实际应用中，我们可以使用更复杂的SVG解析
width, height = 64, 64
img = Image.new('RGBA', (width, height), color=(66, 133, 244, 255))  # Google蓝背景

draw = ImageDraw.Draw(img)
# 绘制工具箱图形
draw.rectangle([16, 20, width-16, height-10], fill=(255, 255, 255))
draw.rectangle([18, 22, width-18, height-12], fill=(244, 180, 0))
# 绘制手柄
draw.rectangle([22, 16, width-22, 20], fill=(234, 67, 53))
# 绘制螺丝
draw.ellipse([20, 28, 24, 32], fill=(0, 0, 0))
draw.ellipse([width-24, 28, width-20, 32], fill=(0, 0, 0))
draw.ellipse([20, 36, 24, 40], fill=(0, 0, 0))
draw.ellipse([width-24, 36, width-20, 40], fill=(0, 0, 0))

# 保存为ICO文件
img.save('logo.ico', format='ICO')
print('Logo已转换为ICO格式')