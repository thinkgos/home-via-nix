# AI

AI CLI 配置入口为 `home/ai/ai.nix`.

## 模块

| 模块 | 路径 | 说明 |
| ------ | ------ | ------ |
| Claude Code | `home/ai/claude` | `programs.claude-code`, 配置目录 `~/.claude`, 包含 settings, plugins, hooks, rules, MCP servers 和 skills |
| Codex | `home/ai/codex` | `programs.codex`, 包含 settings, profiles, model providers, hooks, rules 和 skills |
| OpenCode | `home/ai/opencode` | `programs.opencode`, 配置位于 `$XDG_CONFIG_HOME/opencode`, 包含 CLI, TUI, themes, agents, commands 和 tools |
| Herdr | `home/ai/herdr` | 启用 `programs.herdr`, 当前 settings 为空 |
| DeepSeek | `home/ai/deepseek` | 安装 `deepseek-harness` 的预留模块 |
| MCP | `home/ai/mcp.nix` | 启用 `programs.mcp`, 配置 `codegraph` 和 `drawio` servers |

`home/ai/ai.nix` 同时安装 `rtk`, `skills` 和 `openspec`.

## 共享上下文和 skills

- `home/ai/agents/memory.md` 是 Claude Code 和 Codex 的全局上下文. Claude Code 通过 `context`, Codex 通过 `contextOverride` 引用.
- `home/ai/agents/skills.nix` 由 Claude Code, Codex 和 OpenCode 共用. 当前包含来自 `mattpocock/skills` 的 `grill-me`.
- Codex 不读取软链接形式的规则文件. 激活配置时会把 `home/ai/codex/rules/git.rules` 和 `non-effect.rules` 合并写入 `~/.codex/rules/merged.rules`.
- Codex 的模型 provider 和 profile 位于 `home/ai/codex/settings/model_providers.nix` 和 `home/ai/codex/profiles.nix`.
- OpenCode 的全局 `context` 当前为空, 不引用共享 `memory.md`.

## Provider 和凭据

- `home/shell/templates/credentials` 在首次激活时生成 `~/.config/zsh/.zshrc-credentials`. 已有文件不会被覆盖, 可在其中填写 API Key 和 `AI_CLAUDE_PROVIDER`.
- `home/shell/templates/ai` 生成 `$XDG_CONFIG_HOME/zsh/.zshrc-ai`, 根据 `AI_CLAUDE_PROVIDER` 设置 `ANTHROPIC_BASE_URL`, `ANTHROPIC_AUTH_TOKEN`, `ANTHROPIC_MODEL` 等变量.
- Zsh 在每次命令前加载 `.zshrc-credentials` 和 `.zshrc-ai`.
- Claude provider 支持 `claude`, `mimo`, `mimo-tp`, `deepseek`, `openrouter`, `nvidia` 和 `custom`. `custom` 可继续选择 `wb-cn`, `wb-gl` 或 `trae`.
- Codex provider 使用 `AI_MIMO_API_KEY`, `AI_MIMO_TP_API_KEY`, `AI_DEEPSEEK_API_KEY` 和 `AI_CUSTOM_API_KEY`.
- `drawio-mcp` 由 `roles/npm` 安装, `codegraph` 由 Home Manager 安装.

## 初始化

先切换 Home Manager 配置, 再初始化 `rtk` 全局集成:

```shell
home-manager switch --flake .#<配置名>
./bootstrap-ai.sh
```

## 扩展配置

- 修改所有代理共用的上下文时, 编辑 `home/ai/agents/memory.md`.
- 添加多个工具共用的 skill 时, 编辑 `home/ai/agents/skills.nix`.
- 添加外部 skill 依赖时, 用 `npins` 固定版本, 并在 `overlays/npins.nix` 和 `home/ai/agents/skills.nix` 中引用.
- 添加 MCP server 时, 编辑 `home/ai/mcp.nix`.
- 修改后先运行 `home-manager build --flake .#<配置名>`.
