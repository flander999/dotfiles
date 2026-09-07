# Neovim 配置使用说明

## 基础操作

| 快捷键 | 功能 |
|--------|------|
| `Space` | Leader 键（前置键） |
| `<leader>w` | 保存文件 |
| `<leader>q` | 退出 |
| `<leader>Q` | 强制退出（不保存） |
| `Ctrl-h/j/k/l` | 窗口间移动 |
| `Alt-j/k` | 当前行/选中行上下移动 |
| `Ctrl-o/i` | 跳转列表中后退/前进 |

## 文件与搜索（Telescope）

| 快捷键 | 功能 |
|--------|------|
| `<leader>ff` | 搜索文件 |
| `<leader>fg` | 全文搜索 |
| `<leader>fb` | 缓冲区列表 |
| `<leader>fh` | 帮助文档 |
| `<leader>fk` | 快捷键搜索 |
| `<leader>e` | 文件浏览器（nvim-tree） |

## 代码跳转（LSP）

| 快捷键 | 功能 |
|--------|------|
| `gd` | 跳转到定义 |
| `gD` | 跳转到声明 |
| `gr` | 查找引用 |
| `gi` | 跳转到实现 |
| `gy` | 跳转到类型定义 |
| `K` | 悬停查看文档 |
| `[d` / `]d` | 上一个/下一个诊断 |
| `<leader>cd` | 查看当前诊断详情 |

## 代码操作（LSP）

| 快捷键 | 功能 |
|--------|------|
| `<leader>rn` | 重命名符号 |
| `<leader>ca` | 代码操作（自动修复等） |
| `<leader>fm` | 格式化文档 |
| `<leader>xx` | 诊断面板（Trouble） |
| `<leader>xr` | 引用面板（Trouble） |

## OpenCode 集成

| 快捷键 | 功能 |
|--------|------|
| `<leader>oa` | 向 OpenCode 提问（自动带当前光标/选中上下文） |
| `<leader>os` | 选择预设 prompt（解释/修复/优化/测试等） |
| `go` + 文本对象（如 `goap`） | 将选区发送给 OpenCode |
| `goo` | 将当前行发送给 OpenCode |
| `<S-C-u>` / `<S-C-d>` | 上下滚动 OpenCode 会话 |
| `Esc`（OpenCode 终端内） | 退出交互模式，切到 normal 模式 |

## 常用工具

| 快捷键 | 功能 |
|--------|------|
| `gcc` | 注释/取消注释当前行 |
| `gc` + 文本对象 | 注释/取消注释（如 `gcap` 注释段落） |
| `gcc`（visual） | 注释/取消注释选中区域 |
| `zR` / `zM` | 展开/折叠全部代码 |
| `za` / `zA` | 展开/折叠当前层级 |
| `zc` / `zo` / `zC` / `zO` | 关闭/打开当前/递归折叠 |
| 自动 | 括号、引号自动补全（autopairs） |
| 自动 | 缩进竖线（indent-blankline） |
| 自动 | 括号按层级着色（rainbow-delimiters） |
| 自动 | TODO / FIXME 关键字高亮（todo-comments） |
| 自动 | 代码折叠线（nvim-ufo） |
| 按 `<leader>` 后等待 | 弹出快捷键提示菜单（which-key） |

## 自动补全

| 快捷键 | 功能 |
|--------|------|
| `Ctrl-n/p` | 上/下选择补全项 |
| `Tab` | 选择下一项 / 展开代码片段 |
| `Shift-Tab` | 选择上一项 / 回退片段 |
| `Ctrl-Space` | 手动触发补全 |
| `Enter` | 确认选择 |
| `Ctrl-e` | 关闭补全菜单 |

## Treesitter 选区

> 需要先安装语言解析器：`:TSInstall lua c cpp python rust go javascript typescript bash`

| 快捷键 | 功能 |
|--------|------|
| `]f` / `[f` | 下一个/上一个函数 |
| `]c` / `[c` | 下一个/上一个类 |
| `af` / `if` | 选中函数外层/内层（跟在 `d`/`c`/`v`/`y` 后用，如 `vaf`） |
| `ac` / `ic` | 选中类外层/内层 |
| `Enter`（visual 模式） | 增量选择 |
| `Shift-Tab`（visual 模式） | 减量选择 |

## Git

| 快捷键 | 功能 |
|--------|------|
| `<leader>gg` | 打开 lazygit（全功能 Git TUI） |
| `<leader>gf` | lazygit 过滤当前文件提交 |
| `]h` / `[h` | 下一个/上一个 git hunk |
| `<leader>hs` / `<leader>hr` | 暂存/撤销当前 hunk |
| `<leader>hS` | 暂存整个文件 |
| `<leader>hb` | 查看当前行 blame |
| `<leader>hB` | 查看当前行完整 blame |
| `<leader>hd` | 文件 diff |
| `<leader>hp` | 悬浮预览 hunk |
| `<leader>hR` | 刷新 gitsigns 状态 |

## Markdown

| 快捷键 | 功能 |
|--------|------|
| 自动 | 打开 md 文件实时渲染（标题、列表、代码块等） |
| `<leader>mg` | 使用 glow 预览 markdown（需先装 glow） |

## AI（DeepSeek）

> 前置条件：设置环境变量 `set -gx DEEPSEEK_API_KEY "your-key"`（fish）

| 快捷键 | 功能 |
|--------|------|
| `<leader>aa` | 打开/关闭 AI 聊天窗口 |
| `<leader>ac` | 将选中代码添加到 AI 聊天（visual 模式） |
| `<leader>ae` | AI 解释选中的代码（visual 模式） |
| `<leader>ar` | AI 重构选中的代码（visual 模式） |
| `<C-s>`（聊天窗内） | 发送消息 |

## 其他

- **主题**：bamboo.nvim（暖绿色系），支持 `vulgaris`/`multiplex`/`light` 三种风格
- **通知**：操作提示以浮动窗口显示（nvim-notify + noice）
- **状态栏**：lualine 显示分支、diff、诊断、文件信息、光标位置
- **LSP 安装**：通过 Mason 自动管理，`:Mason` 手动管理

## 迁移到新系统

1. 复制 `~/.config/nvim/` 到新机器
2. 安装前置依赖：

```bash
# Arch
sudo pacman -S neovim git npm lazygit glow
# Ubuntu/Debian
sudo apt install neovim git npm lazygit glow
```

3. 设置 DeepSeek API key（fish）：
```fish
set -gx DEEPSEEK_API_KEY "your-key"
```

4. 首次启动 nvim，等待插件、LSP server、treesitter 解析器自动安装
5. LSP 安装完后，手动装 treesitter 解析器：
```vim
:TSInstall lua c cpp python rust go javascript typescript bash markdown html css json yaml toml vim vimdoc
```
