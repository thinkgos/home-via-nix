{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/desktop/session-menu/
  programs.noctalia.settings.shell.session = {
    grid = true;
    grid_columns = 3;
    show_shortcuts = true;
    actions = [
      {
        enabled = true;
        action = "command";
        command = "/bin/loginctl lock-session";
        label = "锁屏";
        shortcut = "l";
        glyph = "lock";
        variant = "secondary";
      }

      {
        enabled = true;
        action = "logout";
        label = "注销";
        shortcut = "e";
        variant = "default";
        countdown_seconds = 5;
      }
      {
        enabled = true;
        action = "shutdown";
        label = "关机";
        shortcut = "s";
        variant = "default";
        countdown_seconds = 5;
      }
      {
        enabled = true;
        action = "reboot";
        label = "重启";
        shortcut = "r";
        variant = "default";
        countdown_seconds = 5;
      }
      {
        enabled = true;
        action = "command";
        command = "/bin/systemctl hibernate";
        label = "休眠";
        shortcut = "h";
        variant = "default";
        countdown_seconds = 5;
      }
      {
        enabled = true;
        action = "suspend";
        command = "/bin/systemctl suspend";
        label = "挂起";
        shortcut = "u";
        variant = "default";
        countdown_seconds = 5;
      }
    ];
  };
}
