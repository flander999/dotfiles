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
│   ├── routingA.rules
│   └── configure.sh
├── install.sh       # 一键安装
├── Makefile         # stow 快捷命令
└── README.md
```

> ⚠️ **Hyprland 配置格式**：Hyprland 0.57+ 只读取 Lua 格式 `hyprland.lua`；同时保留旧版 `hyprland.conf` 作向前兼容（供尚不支持 Lua 的旧版 Hyprland）。两者内容等价，新增配置请同步更新，详见 `config/hypr/.config/hypr/README.md`。

## 新机器安装

> ⚠️ 顺序很重要：install.sh 里有 AUR 装包、`git clone` GitHub（yay / oh-my-zsh / zsh 插件）等**需要代理**的步骤。国内新机器请**先配好 v2rayA 透明代理，再跑 install.sh**，否则会卡在 GitHub/AUR 下载。

```bash
# 0. 拉取仓库（GitHub 不通时可改用镜像或手动拷贝）
git clone <repo-url> ~/dotfiles
cd ~/dotfiles

# 1. 添加 archlinuxcn 仓库（v2raya 只在 archlinuxcn，官方 core/extra 没有）
sudo tee -a /etc/pacman.conf >/dev/null <<'EOF'

[archlinuxcn]
SigLevel = Optional TrustedOnly
Server = https://mirrors.tuna.tsinghua.edu.cn/archlinuxcn/$arch
Server = https://mirrors.ustc.edu.cn/archlinuxcn/$arch
Server = https://mirrors.aliyun.com/archlinuxcn/$arch
EOF
sudo pacman -Sy

# 2. 导入 archlinuxcn 密钥环（首次会提示导入 PGP key，选 y）
sudo pacman -S --needed archlinuxcn-keyring

# 3. 装 v2rayA（archlinuxcn 仓库，走国内镜像，不需要代理）
sudo pacman -S --needed v2raya v2ray jq
sudo systemctl enable --now v2raya

# 4. 无头配置 v2rayA（交互式：登录 + 导入订阅 + TUN 透明代理 + RoutingA 分流 + 启动）
./v2raya/configure.sh

# 5. 透明代理已就绪，执行完整安装（AUR/GitHub 由 TUN 接管）
./install.sh
```

> 有桌面环境时，第 2 步也可以打开 http://127.0.0.1:2017 在网页里手动配置（见下方「v2rayA 代理配置」）。

## 迁移后手动调整

| 项目 | 说明 |
|------|------|
| 显示器配置 | `~/.config/hypr/hyprland.lua` — 运行 `hyprctl monitors` 获取输出名（默认自动匹配所有显示器） |
| WeChat | 手动下载 AppImage 到 `~/Downloads/` |
| SSH keys | 手动 rsync `~/.ssh/` |
| go-musicfox cookie | 在 `config.toml` 中重新填入网易云 cookie |
| v2raya 代理 | 导入服务器订阅 + 导入 RoutingA 规则，见下方「v2rayA 代理配置」 |
| openfortivpn | 公司 VPN 已随 install.sh 安装，但需手动填 `/etc/openfortivpn/config`（host/username/password） |

## v2rayA 代理配置

`install.sh` 会自动安装 v2raya 并启用 `v2raya.service`。但**服务器订阅（含凭据）不进 git**，有两种配置方式：

### 方式一：无头脚本（推荐，无需浏览器）

```bash
./v2raya/configure.sh
```

交互式完成：登录/注册 → 导入订阅 → 配置 TUN 透明代理 + RoutingA 分流 + 嗅探 → 启动核心。

### 方式二：Web UI 手动配置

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

> ⚠️ 仓库里是**可移植模板**；本机可能有机器专属配置（如 hypr 的双屏/微信/anki）。`restow` 会用模板覆盖本机，先备份再跑。详见 `config/hypr/.config/hypr/README.md`。
