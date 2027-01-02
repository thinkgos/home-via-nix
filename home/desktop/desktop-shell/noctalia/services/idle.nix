{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/services/idle/
  programs.noctalia.settings.idle = {
    behavior_order = [
      "remind"
      "screen-backlight-fade"
      "screen-off"
      "lock"
    ];
    pre_action_fade_seconds = 0.0;
    behavior = {
      remind = {
        enabled = true;
        timeout = 300;
        # timeout = 5;
        action = "command";
        command = "/bin/notify-send 'You are idle!'";
        resume_command = ''/bin/notify-send " Welcome Back" " Enjoy !!!"'';
      };
      screen-backlight-fade = {
        enabled = true;
        timeout = 600;
        # timeout = 10;
        action = "command";
        # BUG: 键盘背光没法控制, 没有找到设备名. HDMI 不能用此方式, 需要用ddcutil
        command = "${pkgs.brightnessctl}/bin/brightnessctl -s -d '*backlight*' set 40"; # turn down screen backlight.
        resume_command = "${pkgs.brightnessctl}/bin/brightnessctl -r -d '*backlight*'"; # resume screen backlight.
      };
      screen-off = {
        enabled = true;
        timeout = 660;
        # timeout = 12;
        action = "screen_off";
      };
      lock = {
        enabled = true;
        timeout = 900;
        # timeout = 15;
        action = "command";
        command = "/bin/loginctl lock-session";
        resume_command = "/bin/loginctl unlock-session";
      };
    };
  };
}
