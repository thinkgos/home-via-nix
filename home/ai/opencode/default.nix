{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://opencode.ai/docs/
  # https://nix-community.github.io/home-manager/options/home-manager/programs/opencode.html
  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;
    # 扩展包
    extraPackages = [ ];
    # 可变配置,
    # 如果可变, home-manager声明的配置,
    # 将通过 OPENCODE_CONFIG, OPENCODE_TUI_CONFIG, OPENCODE_CLI_CONFIG_CONTENT 加载进来
    mutableSettings = false;
    # cli特殊配置, 位于 $XDG_CONFIG_HOME/opencode/cli.json.
    # https://opencode.ai/docs/cli/config
    cli = import ./cli.nix { inherit config lib pkgs; };
    # tui特殊配置(已弃用), 位于 $XDG_CONFIG_HOME/opencode/tui.json.
    # https://opencode.ai/docs/tui#configure
    tui = { };
    # 是否校验生成的文件
    validateFiles = {
      cli = false;
      config = false;
      tui = false;
    };
    # 自定义themes, 位于 $XDG_CONFIG_HOME/opencode/themes/<name>.json
    # https://opencode.ai/docs/themes/
    themes = import ./themes.nix { inherit config lib pkgs; };
    # 自定义settings, 位于 $XDG_CONFIG_HOME/opencode/opencode.json
    # https://opencode.ai/docs/config/
    settings = import ./settings { inherit config lib pkgs; };
    # 全局上下文, 位于 $XDG_CONFIG_HOME/opencode/AGENTS.md.
    context = "";
    # 自定义agents, 位于 $XDG_CONFIG_HOME/opencode/agents/
    agents = import ./agents.nix { inherit config lib pkgs; };
    # 自定义commands, 位于 $XDG_CONFIG_HOME/opencode/commands/
    commands = import ./commands.nix { inherit config lib pkgs; };
    # 自定义skills, 位于 $XDG_CONFIG_HOME/opencode/skills/
    #  https://opencode.ai/docs/skills/
    skills = import ../agents/skills.nix { inherit config lib pkgs; };
    # 自定义tools, 位于 $XDG_CONFIG_HOME/opencode/tools/
    # https://opencode.ai/docs/tools/
    tools = import ./tools.nix { inherit config lib pkgs; };
    # 是否使能web服务
    web = {
      enable = false;
      # 环境变量文件, 需要绝对路径, 且里面的值为KEY=VALUE, 每行一条.
      environmentFile = null;
      # 扩展参数
      extraArgs = [ ];
    };
  };
}
