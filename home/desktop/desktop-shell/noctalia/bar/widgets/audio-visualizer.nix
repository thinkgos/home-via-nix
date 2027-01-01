{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/audio_visualizer/
  programs.noctalia.settings.widget.audio_visualizer = {
    type = "audio_visualizer";
    width = 128;
    bands = 16;
    mirrored = true;
    centered = true;
    show_wave = false;
    show_when_idle = false;
    color_1 = "primary";
    color_2 = "secondary";
  };
}
