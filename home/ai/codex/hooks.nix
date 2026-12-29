{
  config,
  lib,
  pkgs,
  ...
}:
{
  # SessionStart = [
  #   {
  #     # https://docs.caveman.so/caveman/installation
  #     # npx -y github:JuliusBrussee/caveman -- --only codex
  #     matcher = "startup|resume|clear|compact";
  #     hooks = [
  #       {
  #         type = "command";
  #         command = ''${pkgs.nodejs}/bin/node "${config.home.homeDirectory}/.codex/caveman/hooks/codex-sessionstart.js"'';
  #         timeout = 5;
  #         statusMessage = "Loading caveman mode";
  #       }
  #     ];
  #   }
  # ];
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
