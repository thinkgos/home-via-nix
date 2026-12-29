{
  config,
  lib,
  pkgs,
  ...
}:
{
  # worktrunk 的 hook 由 @home/programs/git/worktrunk.nix 定义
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
