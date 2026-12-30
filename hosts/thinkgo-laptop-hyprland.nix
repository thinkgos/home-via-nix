{ lib, pkgs }:
lib.recursiveUpdate (import ./preset.nix { inherit lib pkgs; }) {
  username = "thinkgo";
  desktop = {
    window = "hyprland";
    window-version = "hyprland";
    monitor-primary = "eDP-1";
    monitor-secondary = "HDMI-A-1";
  };
  components = [
    # 键鼠共享
    # "deskflow"
    # "lan-mouse"
    # "lan-mouse-client"
  ];
  apps = [
    # "nushell"
    # "yt-dlp"
    # "wayvnc"
    # "sunshine"
    # "obs-studio"
    # 视频剪辑
    # "aegisub"
    # "subtitlecomposer"
    # "subtitleedit"
    # "ffsubsync"
    # "python313Packages.subliminal"
    # 长编译
    # "deepseek"
    # "opencode"
    # "chatgpt"
    # "sccache"
    "kache"
    "goup-rs"
  ];
  lang = [
    "go"
    "rust"
    "python"
    # "cpp"
  ];
}
