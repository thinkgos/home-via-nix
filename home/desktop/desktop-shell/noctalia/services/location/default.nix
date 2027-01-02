{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./brightness.nix
    ./nightlight.nix
    ./weather.nix
  ];

  # 地理位置
  # https://docs.noctalia.dev/noctalia/services/location/
  programs.noctalia.settings.location = {
    auto_locate = false;
    address = "Fuzhou";
    # latitude = 26.07;
    # longitude = 119.30;
    custom_schedule = true;
    sunrise = "07:00"; # 日出时间
    sunset = "20:30"; # 日落时间
  };
}
