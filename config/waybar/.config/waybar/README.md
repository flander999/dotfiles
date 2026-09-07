# Waybar Configuration

基于 [josean-dev/dev-environment-files](https://github.com/josean-dev/dev-environment-files) 的 waybar 配置。

## 文件说明

| 文件 | 说明 |
|------|------|
| `config.jsonc` | waybar 主配置文件 |
| `style.css` | waybar 样式文件 |
| `auto-reload.sh` | 修改配置后自动重载 waybar |
| `custom_modules/media/media-now-playing.sh` | 显示当前播放曲目（滚动显示） |
| `custom_modules/media/media-animation.sh` | 媒体播放动画指示器 |
| `custom_modules/media/media-time.sh` | 显示媒体播放进度 |

## 模块布局

```
[workspaces] [media]          [clock]          [submap] [volume] [battery] [bluetooth] [network] [cpu] [memory]
```

## 依赖列表

### 核心依赖（必须安装）

| 包名 | 安装命令 | 说明 |
|------|----------|------|
| **waybar** | `pacman -S waybar` | waybar 本体 |
| **Hyprland** | `pacman -S hyprland` | 窗口管理器（使用 hyprland/workspaces, hyprland/submap 模块） |
| **playerctl** | `pacman -S playerctl` | 媒体控制（自定义 media 脚本依赖） |
| **zscroll** | `yay -S zscroll` | 滚动文本显示（media-now-playing.sh 依赖） |
| **pavucontrol** | `pacman -S pavucontrol` | 音量控制 GUI（音量滑块点击弹出） |
| **inotify-tools** | `pacman -S inotify-tools` | auto-reload.sh 文件监控 |
| **ttf-jetbrains-mono-nerd** | `yay -S ttf-jetbrains-mono-nerd` | Nerd Font 图标字体 |

### 可选依赖（on-click 动作）

| 包名 | 安装命令 | 对应模块 | 说明 |
|------|----------|----------|------|
| btop | `pacman -S btop` | cpu | CPU 模块点击打开 |
| htop | `pacman -S htop` | memory | 内存模块点击打开 |
| bluetui | `yay -S bluetui` | bluetooth | 蓝牙模块点击打开 |
| ghostty | `yay -S ghostty` | 多个模块 | 终端模拟器，用于运行 TUI 程序 |
| google-chrome-stable | 已安装 | clock | 日历模块点击打开（可换成任意浏览器） |
| nmtui | 随 NetworkManager 安装 | network | 网络模块点击打开 |

> **注意**: `ghostty` 作为终端模拟器用于多个 on-click 动作，如不想安装可替换为你已有的终端。

## 一键安装所有依赖

```bash
# 官方仓库
sudo pacman -S waybar hyprland playerctl pavucontrol inotify-tools btop htop

# AUR
yay -S zscroll bluetui ghostty ttf-jetbrains-mono-nerd
```

## 配置来源

- 原始仓库: [josean-dev/dev-environment-files](https://github.com/josean-dev/dev-environment-files)
- 配置路径: `waybar/.config/waybar/`
