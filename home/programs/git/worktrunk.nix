{
  config,
  lib,
  pkgs,
  ...
}:
{
  # git worktree 管理
  # https://nix-community.github.io/home-manager/options/home-manager/programs/worktrunk.html
  # https://worktrunk.dev/
  programs.worktrunk = {
    enable = true;
    enableZshIntegration = true;
    claudeCodeIntegration = {
      enable = true;
      activityTrackingHooks = config.programs.worktrunk.claudeCodeIntegration.enable;
      configurationSkill = false;
      statusLine = config.programs.worktrunk.claudeCodeIntegration.enable;
      switchCreateSkill = config.programs.worktrunk.claudeCodeIntegration.enable;
      worktreeHooks = config.programs.worktrunk.claudeCodeIntegration.enable;
    };
    settings = { };
  };
}
