{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/lockscreen/
  programs.noctalia.settings = {
    wallpaper = {
      enabled = true;
      fill_mode = "crop";
      fill_color = "#6c6c6cee";
      default.path = "${config.xdg.dataHome}/wallpapers/scenery/2.png";
      directory = "${config.xdg.dataHome}/wallpapers";
      per_monitor_directories = false;
      transition = [
        "fade"
        "wipe"
        "disc"
        "stripes"
        "zoom"
        "honeycomb"
        "vortex"
        "pixel"
        "diamond"
        "golden"
        "melt"
        "crt"
      ];
      transition_duration = 1500;
      edge_smoothness = 0.3;
      transition_on_startup = false;
      sync_transitions = true;
    };
    backdrop = {
      enabled = true;
      blur_intensity = 0.5;
      tint_intensity = 0.3;
    };
  };
}
