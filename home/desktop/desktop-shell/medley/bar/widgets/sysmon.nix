{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 监控
  programs.waybar.settings.main = {
    # 监控组 ✅
    "group/monitor#drawer" = {
      orientation = "horizontal";
      drawer = {
        transition-duration = 500;
        children-class = "not-clock";
        transition-left-to-right = true;
      };
      modules = [
        "group/monitor"
        "group/monitor#expand"
      ];
    };
    "group/monitor" = {
      orientation = "horizontal";
      modules = [
        "cpu"
        "memory"
      ];
    };
    "group/monitor#expand" = {
      orientation = "horizontal";
      modules = [
        "disk"
        "disk#home"
        "temperature"
      ];
    };

    # 监控组 - cpu ✅
    cpu = {
      interval = 15;
      tooltip = true;
      format = " {icon} {usage}%";
      format-icons = [
        "<span color='#69ff94'>▁</span>" # green
        "<span color='#2aa9ff'>▂</span>" # blue
        "<span color='#f8f8f2'>▃</span>" # white
        "<span color='#f8f8f2'>▄</span>" # white
        "<span color='#ffffa5'>▅</span>" # yellow
        "<span color='#ffffa5'>▆</span>" # yellow
        "<span color='#ff9977'>▇</span>" # orange
        "<span color='#dd532e'>█</span>" # red
      ];
      on-click = "${pkgs.mission-center}/bin/missioncenter";
    };
    # 温度
    temperature = {
      interval = 5;
      tooltip = true;
      hwmon-path = [
        "/sys/class/hwmon/hwmon1/temp1_input"
        "/sys/class/thermal/thermal_zone0/temp"
      ];
      critical-threshold = 80;
      format-critical = "󰸁 {temperatureC}°C";
      format = " {temperatureC}°C";
      tooltip-format = " {temperatureC}°C";
    };
    # 监控组 - 内存 ✅
    memory = {
      interval = 10;
      format = " {percentage}%";
      states = {
        warning = 70;
        critical = 90;
      };
      tooltip = true;
      tooltip-format = "{used:0.1f}GB / {total:0.1f}GB\nAvail: {avail:0.1f}GB";
      on-click = "${pkgs.mission-center}/bin/missioncenter";
    };
    # 监控组 - 硬盘 ✅
    disk = {
      interval = 300;
      format = "󰋊 {percentage_used}%";
      path = "/";
      tooltip = true;
      tooltip-format = "{used} / {total}\nAvail: {free} ({percentage_free}%)";
      on-click = "${pkgs.mission-center}/bin/missioncenter";
    };
    # 监控组 - 硬盘数据卷 ✅
    "disk#home" = {
      interval = 300;
      format = "󱘲 {percentage_used}%";
      path = "/mms";
      tooltip = true;
      tooltip-format = "{used} / {total}\nAvail: {free} ({percentage_free}%)";
      on-click = "${pkgs.mission-center}/bin/missioncenter";
    };
  };
}
