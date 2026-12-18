{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://learn.chatgpt.com/docs/configuration
  # https://learn.chatgpt.com/zh-Hans/docs/configuration
  # https://nix-community.github.io/home-manager/options/home-manager/programs/codex.html
  programs.codex = {
    enable = true;
    enableMcpIntegration = false;
    marketplaces = import ./marketplaces.nix { inherit config lib pkgs; };
    plugins = import ./plugins.nix { inherit config lib pkgs; };
    #  https://github.com/openai/codex/blob/main/codex-rs/config.md
    mutableSettings = true;
    settings = import ./settings.nix { inherit config lib pkgs; };
    profiles = import ./profiles.nix { inherit config lib pkgs; };
    # 全局上下文
    # context = ""; # CODEX_HOME/AGENTS.md
    # 全局上下文覆盖值, 默认使用 AGENTS.override.md 而不是 AGENTS.md, 目前内容一致
    # contextOverride = null; # CODEX_HOME/AGENTS.override.md
    hooks = import ./hooks.nix { inherit config lib pkgs; };
    rules = import ./rules.nix { inherit config lib pkgs; };
    skills = import ./skills.nix { inherit config lib pkgs; };
  };
}
