{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 音频模拟器
  programs.waybar.settings.main.cava = {
    # 更多配置 查看 cava.nix 配置
    cava_config = "${config.xdg.configHome}/cava/waybar-cava-raw.conf";
    # cava_config = "${config.xdg.configHome}/cava/waybar-cava-3.conf"; # BUG, SDL
    input_delay = 2;
    sleep_timer = 5;
    hide_on_silence = true;
    format-icons = [
      "▁"
      "▂"
      "▃"
      "▄"
      "▅"
      "▆"
      "▇"
      "█"
    ];
    actions = {
      on-click-right = "mode";
    };
  };
}
