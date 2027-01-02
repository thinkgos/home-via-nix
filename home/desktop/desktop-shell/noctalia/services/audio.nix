{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 音频
  # https://docs.noctalia.dev/noctalia/services/audio/
  programs.noctalia.settings.audio = {
    colorize_icons = false; # 应用图标着色
    enable_overdrive = false; # 音量增益可以超过100%
    enable_sounds = true; # 音效总开关
    enable_volume_sounds = true; # 音量提示音
    enable_notification_sounds = true; # 通知提示音
    enable_power_sounds = true; # 电源提示音
    enable_screenshot_sounds = true; # 截图提示音
    sound_volume = 0.5; # 音效音量
    sound_theme = "freedesktop";
    spectrum_frame_rate = 60; # 频谱可视化帧率
    application_volume_sinks = [ ]; # 若要通过"应用程序音频卷"控制专用虚拟接收端
  };
}
