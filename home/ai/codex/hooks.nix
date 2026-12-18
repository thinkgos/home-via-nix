{
  config,
  lib,
  pkgs,
  ...
}:
{
  SessionStart = [ ];
  PreToolUse = [
    {
      matcher = "^Bash$";
      hooks = [
        {
          type = "command";
          command = "${pkgs.rtk}/bin/rtk hook codex";
          timeout = 30;
          statusMessage = "Running rtk command";
        }
      ];
    }
  ];
  PostToolUse = [ ];
}
