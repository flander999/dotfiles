# Hyprland 配置说明

## 快捷键

| 快捷键 | 功能 |
|--------|------|
| **应用启动** ||
| `SUPER + Q` | 终端 (kitty) |
| `SUPER + R` | 应用启动器 (rofi) |
| `SUPER + E` | 微信 (WeChat AppImage) |
| `SUPER + B` | Chrome 浏览器 |
| `SUPER + F` | 文件管理器 (Thunar) |
| **窗口操作** ||
| `SUPER + C` | 关闭当前窗口 |
| `SUPER + V` | 浮动/平铺切换 |
| `SUPER + SHIFT + F` | 全屏切换 |
| `SUPER + P` | 伪平铺切换 (dwindle) |
| `SUPER + M` | 退出 Hyprland |
| **焦点切换** ||
| `SUPER + ←/→/↑/↓` | 切换窗口焦点 |
| `SUPER + SHIFT + ←/→/↑/↓` | 移动窗口 |
| `SUPER + CTRL + ←/→/↑/↓` | 调整窗口大小 |
| **工作区** ||
| `SUPER + 1-6` | 切换到工作区 1-6 |
| `SUPER + SHIFT + 1-6` | 将窗口移到工作区 1-6 |
| `SUPER + SHIFT + ,` | 将工作区移到左边显示器 |
| `SUPER + SHIFT + .` | 将工作区移到右边显示器 |
| `SUPER + T` | 切换分栏布局 |
| **鼠标** ||
| `SUPER + 左键拖拽` | 移动窗口 |
| `SUPER + 右键拖拽` | 调整窗口大小 |

## 配置结构

| 区块 | 说明 |
|------|------|
| `basic` | 窗口边框、间距、颜色 |
| `displayer` | 显示器设置 (eDP-1 + HDMI-A-1) |
| `workspace` | 工作区分配到显示器 |
| `decoration` | 圆角、模糊、阴影 |
| `animations` | 窗口动画效果 |
| `input` | 键盘 (中/英切换)、触摸板 |
| `window rules` | 特定应用浮动 (pavucontrol) |
| `auto start` | 自启动 (fcitx5, waybar) |
| `keybingds` | 快捷键绑定 |

## 中英文切换

按 `Alt + Shift` 切换中文/英文输入。

## 常用命令

```bash
hyprctl reload  # 重载配置
hyprctl clients # 查看窗口信息 (class/title)
```
