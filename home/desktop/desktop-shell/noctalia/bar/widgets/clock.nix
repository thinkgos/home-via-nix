{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/clock/
  programs.noctalia.settings.widget.clock = {
    format = " {:%d月%m日} {:%H:%M}";
    vertical_format = "\n{:%d月%m日}{:%H时\n%M分}";
    tooltip_format = "{:%A %Y年%d月%m日} {:%H:%M:%S}";
  };
}
