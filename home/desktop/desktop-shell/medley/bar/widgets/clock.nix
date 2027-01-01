{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 时钟
  programs.waybar.settings.main.clock = {
    interval = 60;
    format = " {:%m月%d日 %H:%M}";
    format-alt = " {:%Y年%m月%d日 %H:%M}";
    tooltip-format = "{:%Y年%m月%d日 %A}\n\n<tt><small>{calendar}</small></tt>";
    calendar = {
      mode = "month";
      mode-mon-col = 3;
      on-scroll = 1;
      format = {
        months = "<span color='#ffead3'><b>{}</b></span>";
        days = "<span color='#ecc6d9'><b>{}</b></span>";
        weeks = "<span color='#99ffdd'><b>W{}</b></span>";
        weekdays = "<span color='#ffcc66'><b>{}</b></span>";
        today = "<span color='#ff6699'><b><u>{}</u></b></span>";
      };
    };
    actions = {
      on-click = "mode";
      on-scroll-up = "shift_down";
      on-scroll-down = "shift_up";
    };
  };
}
