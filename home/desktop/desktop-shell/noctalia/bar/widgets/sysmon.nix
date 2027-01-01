{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/sysmon/
  programs.noctalia.settings.widget = {
    cpu = {
      type = "sysmon";
      stat = "cpu_usage";
      visualization = "none";
      show_glyph = true;
      show_value = true;
    };
    cpu-graph = {
      type = "sysmon";
      stat = "cpu_usage";
      visualization = "graph";
      show_glyph = true;
      show_value = false;
    };
    cpu-temp = {
      type = "sysmon";
      stat = "cpu_temp";
      visualization = "none";
      show_glyph = true;
      show_value = true;
    };
    ram = {
      type = "sysmon";
      stat = "ram_used";
      visualization = "none";
      show_glyph = true;
      show_value = true;
    };
    disk = {
      type = "sysmon";
      stat = "disk_used_pct";
      path = "/";
      visualization = "none";
      show_glyph = true;
      show_value = true;
    };
    disk-ext = {
      type = "sysmon";
      stat = "disk_used_pct";
      path = "/mms";
      visualization = "none";
      show_glyph = true;
      show_value = true;
    };
  };
}
