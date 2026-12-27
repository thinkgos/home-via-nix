# 启动器

启动器配置入口为 `home/desktop/wm/components/launcher/launcher.nix`.

## anyrun

| 文件 | 前缀 | 说明 | 使用示例 |
| ------ | ------ | ------ | --------- |
| `applications` | 无 | 应用程序搜索, 启用电源操作 | 直接输入应用名 |
| `actions` | 无 | 自定义动作(需在配置中定义) | 直接输入定义的动作名 |
| `rink` | 无 | 计算器 | 直接输入表达式 |
| `websearch` | `?` | 网页搜索 | `? rust async` |
| `translate` | `/t` | 翻译 | `/t zh-CN>en 你好` |
| `symbols` | `/s` | 符号复制 | `/s arrow` |
| `shell` | `>` | Shell 命令执行 | `> htop` |

## Vicinae

Vicinae 提供应用搜索, 剪贴板历史, 表情搜索和窗口切换. 当前启用以下扩展:

| 扩展 | 说明 |
| ------ | ------ |
| `nix` | 搜索 Nix 包 |
| `github` | 搜索 GitHub 仓库 |
| `nerdfont-search` | 搜索 Nerd Font 图标 |
| `pass` | 搜索密码库条目 |
| `color-converter` | 转换颜色格式 |

扩展源码由 `npins` 固定版本, 并通过 `pkgs.npins-vicinae-extensions` 引用.
