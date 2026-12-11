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
├── v2raya/          # v2rayA 配置（非 stow，手动导入）
│   └── routingA.rules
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
| v2raya 代理 | 导入服务器订阅 + 导入 RoutingA 规则，见下方「v2rayA 代理配置」 |

## v2rayA 代理配置

`install.sh` 已自动安装 v2raya 并启用 `v2raya.service`。但**服务器订阅（含凭据）不进 git**，新机器需手动完成以下几步：

1. 打开 Web UI：http://127.0.0.1:2017 （首次需注册管理员账号）
2. 导入服务器订阅地址（Proxies → Import）
3. 设置关键项（Settings / Dashboard）：

   | 设置 | 值 |
   | --- | --- |
   | Transparent Proxy/System Proxy（模式） | `On: ... Rule Port`（跟随规则端口） |
   | Implementation（实现方式） | `tun` |
   | Traffic Splitting Mode of Rule Port | `RoutingA` |
   | Sniffing | `HTTP + TLS + QUIC` |

4. 导入分流规则：RoutingA 编辑器 → Import → 选择 `v2raya/routingA.rules`（或打开文件复制粘贴到 Text 标签页）

## 日常使用

```bash
make stow-all   # 部署所有配置 (stow)
make restow     # 更新已部署的配置
make delete     # 移除所有链接
```
