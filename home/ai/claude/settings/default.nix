{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://code.claude.com/docs/zh-CN/settings-reference

  theme = "dark-ansi";
  env = {
    # ANTHROPIC_AUTH_TOKEN = "";
    # ANTHROPIC_BASE_URL = "";
    # ANTHROPIC_MODEL = "";
    # ANTHROPIC_DEFAULT_HAIKU_MODEL = "";
    # ANTHROPIC_DEFAULT_HAIKU_MODEL_NAME = "";
    # ANTHROPIC_DEFAULT_OPUS_MODEL = "";
    # ANTHROPIC_DEFAULT_OPUS_MODEL_NAME = "";
    # ANTHROPIC_DEFAULT_SONNET_MODEL = "";
    # ANTHROPIC_DEFAULT_SONNET_MODEL_NAME = "";
    API_TIMEOUT_MS = "300000";
    CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC = "1";
  };
  # statusLine.
  statusLine = {
    type = "command";
    command = "${pkgs.worktrunk}/bin/wt list statusline --format=claude-code";
    padding = 0;
  };
  # git提交和pr的署名
  # https://code.claude.com/docs/zh-CN/settings-reference#attribution
  includeCoAuthoredBy = false;
  attribution = false;
  # attribution = {
  #   commit = "Generated with AI\n\nCo-Authored-By: AI <ai@example.com>";
  #   pr = "";
  #   sessionUrl = false;
  # };

  # 启用的插件
  enabledPlugins = {
    "claude-md-management@claude-plugins-official" = true;
    "code-simplifier@claude-plugins-official" = true;
    "skill-creator@claude-plugins-official" = true;
    "code-review@claude-plugins-official" = true;
    "playwright@claude-plugins-official" = true;
    # "context7@claude-plugins-official" = true; # use cli+skill instead.
    "caveman@anthropic-plugin-directory" = true;
    "ponytail@ponytail-marketplace" = true;
  };
  hooks = import ./hooks.nix { inherit config lib pkgs; };
  permissions = import ./permissions.nix { };
}
