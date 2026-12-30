{
  config,
  lib,
  pkgs,
  ...
}:
{
  SessionStart = [
    {
      # https://docs.caveman.so/caveman/installation
      matcher = "startup|resume|clear|compact|fork";
      hooks = [
        {
          type = "command";
          command = ''${pkgs.nodejs}/bin/node "${pkgs.npins-caveman}/.codex/codex-sessionstart.js"'';
          timeout = 5;
          statusMessage = "Loading caveman mode";
        }
      ];
    }
  ];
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
