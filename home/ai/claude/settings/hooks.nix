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
      matcher = "Bash";
      hooks = [
        {
          type = "command";
          command = "${pkgs.rtk}/bin/rtk hook claude";
        }
      ];
    }
  ];
  PostToolUse = [ ];
}
