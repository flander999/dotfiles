# dotfiles

Hyprland + zsh 桌面环境配置，基于 GNU Stow + Arch Linux。

## 前置条件

完成基础archlinux安装，手动安装 *OR* 使用官方自动化脚本均可

## 目录结构

```
dotfiles/
├── config/          # 应用配置 (stow 模块)
│   ├── hypr/        → ~/.config/hypr/
│   ├── waybar/      → ~/.config/waybar/
│   ├── rofi/        → ~/.config/rofi/
│   ├── mako/        → ~/.config/mako/
│   ├── kitty/       → ~/.config/kitty/
│   ├── ghostty/     → ~/.config/ghostty/
│   ├── fcitx5/      → ~/.config/fcitx5/
│   ├── nvim/        → ~/.config/nvim/
│   ├── thunar/      → ~/.config/Thunar/
│   ├── containers/  → ~/.config/containers/
│   ├── go-musicfox/ → ~/.config/go-musicfox/
│   ├── icons/       → ~/.local/share/icons/
│   └── wallpaper/   → ~/.config/wallpaper/
├── home/            # 用户级 dotfiles
│   ├── zsh/         → ~/.zshrc, ~/.p10k.zsh
│   ├── bash/        → ~/.bashrc
│   └── proxychains/ → ~/.proxychains.conf
├── pkgs/            # 软件包清单
│   ├── official.txt
│   ├── archlinuxcn.txt
│   └── aur.txt
├── install.sh       # 一键安装
├── Makefile         # stow 快捷命令
└── README.md
```

## 新机器安装

```bash
git clone <repo-url> ~/dotfiles
cd ~/dotfiles
./install.sh
```

## 迁移后手动调整

| 项目 | 说明 |
|------|------|
| 显示器配置 | `~/.config/hypr/hyprland.conf` — 运行 `hyprctl monitors` 获取输出名 |
| WeChat | 手动下载 AppImage 到 `~/Downloads/` |
| SSH keys | 手动 rsync `~/.ssh/` |
| go-musicfox cookie | 在 `config.toml` 中重新填入网易云 cookie |
| v2raya 代理 | 需要配置服务器地址 |

## 日常使用

```bash
make stow-all   # 部署所有配置 (stow)
make restow     # 更新已部署的配置
make delete     # 移除所有链接
```
