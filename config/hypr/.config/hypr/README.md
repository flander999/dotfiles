# Hyprland 配置说明

## 配置文件与向前兼容

Hyprland 自 0.51 起改用 Lua 配置，0.57 起**只读取** `hyprland.lua`。本目录同时保留两种格式：

| 文件 | 用途 |
|------|------|
| `hyprland.lua` | **当前主配置**（Hyprland 0.57+，Lua 格式） |
| `hyprland.conf` | **向前兼容**：供尚不支持 Lua 的旧版 Hyprland 使用 |

> 在新版 Hyprland 上，`hyprland.conf` 会被忽略；在旧版上，`hyprland.lua` 不会被读取。两者内容等价（键位、输入法、外观一致），新增配置时请**同时更新**这两个文件，保持同步。

> ⚠️ **本机配置 ≠ 仓库模板**：仓库里存放的是**可移植模板**（自动识别显示器、不含机器专属项、用 `~` 路径、带 MIGRATE 标记）。本机 `~/.config/hypr/` 实际部署的版本可能带有**机器专属差异**（如 `eDP-1`/`HDMI-A-1` 双屏分辨率、微信窗口规则、anki 快捷键、绝对壁纸路径等）。运行 `make restow` / `stow` 会用仓库模板**覆盖**本机配置、丢失这些机器专属设置——覆盖前请先备份，或覆盖后按需补回。

## 快捷键

| 快捷键 | 功能 |
|--------|------|
| **应用启动** ||
| `SUPER + Q` | 终端 (kitty) |
| `SUPER + R` | 应用启动器 (rofi) |
| `SUPER + E` | 微信 (WeChat AppImage) |
| `SUPER + B` | Chrome 浏览器 |
| `SUPER + F` | 文件管理器 (Thunar) |
| `SUPER + S` | 全屏截图到剪贴板 |
| `SUPER + SHIFT + S` | 区域截图到剪贴板 |
| **窗口操作** ||
| `SUPER + C` | 关闭当前窗口 |
| `SUPER + V` | 浮动/平铺切换 |
| `SUPER + SHIFT + F` | 全屏切换 |
| `SUPER + P` | 伪平铺切换 (dwindle) |
| `SUPER + SHIFT + P` | ETX 浮动菜单栏置顶开关 |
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
| **鼠标 / 锁屏 / 媒体键** ||
| `SUPER + 左键拖拽` | 移动窗口 |
| `SUPER + 右键拖拽` | 调整窗口大小 |
| `ALT + L` | 锁屏 (hyprlock) |
| 音量键 / 静音键 | 调节音量、静音 (wpctl) |
| 播放/暂停/上一首/下一首 | 媒体控制 (playerctl) |

## 配置结构

配置集中在 `hyprland.lua` 中，按功能分区：

| 区块 | 说明 |
|------|------|
| `environment variables` | 输入法环境变量 (fcitx5) |
| `monitors` | 显示器设置（默认自动匹配所有显示器） |
| `workspaces` | 工作区 1、2 分配到第一台显示器 |
| `look & feel` | 边框、间距、圆角、模糊、阴影、键盘、触摸板 |
| `animations` | 窗口动画效果 |
| `window rules` | XWayland 拖拽修复（微信外接屏规则见 MIGRATE 注释） |
| `autostart` | 自启动 (fcitx5、waybar、mako、hypridle、swaybg) |
| `keybindings` | 快捷键绑定、鼠标绑定、媒体键 |

## 中英文输入

- 按 `Ctrl + Space` 切换 fcitx5 输入法开关（拼音输入）。
- 按 `Alt + Shift` 切换键盘布局 (中文 `cn` / 英文 `us`)。
- 按 `Super + Space` 在输入法分组间切换。

## 常用命令

```bash
hyprctl reload    # 重载配置
hyprctl clients   # 查看窗口信息 (class/title)
hyprctl getoption input:kb_layout   # 查看当前键盘布局
```

## 锁屏与息屏

| 组件 | 作用 |
|------|------|
| `hyprlock` | 锁屏界面（PAM 认证、时钟、模糊截图背景），配置见 `hyprlock.conf` |
| `hypridle` | 空闲检测与锁屏调度，配置见 `hypridle.conf` |

行为：

- 按 `ALT + L` 或 `loginctl lock-session` 立即锁屏
- 空闲 **5 分钟**自动锁屏
- 锁屏 **30 秒后**（空闲 5m30s）关闭屏幕（DPMS off），动键鼠亮屏但仍需解锁
- 合盖/睡眠前自动锁屏；`hypridle` 由 `hyprland.lua` 的 autostart 启动

解锁：输入当前用户密码后回车。锁屏时音量/媒体键仍可用（见媒体键绑定）。忘记密码可从 TTY（`Ctrl+Alt+F2`）登录后 `pkill hyprlock` 恢复。

## ETX (Exceed TurboX) 浮动菜单栏

ETX 客户端会开两个独立窗口：会话窗口（远程桌面）和一个小浮动菜单栏（class `Exceed TurboX`）。在 Hyprland/Wayland 下这两者可能落到不同 workspace，或菜单栏被其它窗口盖住。

`scripts/etx-menubar-pin.sh`（由 `SUPER + SHIFT + P` 触发）解决此问题：

- 按一次 → `pin` 置顶菜单栏（浮于所有窗口之上、跟随所有 workspace）。
- 再按一次 → 取消置顶，并自动把菜单栏移回**会话窗口所在 workspace**，避免走散。

> 依赖 `hyprctl` 和 `python3`。会话 workspace 是动态探测的，会话换到哪个 workspace 菜单栏就跟到哪。
