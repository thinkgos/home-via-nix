{
  config,
  lib,
  pkgs,
  ...
}:
{
  # cli特殊配置, 位于 $XDG_CONFIG_HOME/opencode/cli.json.
  # https://opencode.ai/docs/cli/config

  theme = {
    name = "catppuccin";
    mode = "system";
  };
  animations = true;
  cursor = {
    style = "block";
    blinking = true;
  };
}
