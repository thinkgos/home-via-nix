{ lib, pkgs }:
lib.recursiveUpdate (import ./preset.nix { inherit lib pkgs; }) {
  username = "cors";
  desktop = {
    window = "niri";
    window-version = "niri";
    monitor-primary = "HDMI-A-1";
    monitor-secondary = "HDMI-A-2";
    disable-power-off-monitors = true;
  };
  components = [
    # 键鼠共享
    # "deskflow"
    # "lan-mouse"
    "lan-mouse-client"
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
    "deepseek"
    "opencode"
    "chatgpt"
    "sccache"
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
