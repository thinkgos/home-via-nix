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
      # 由 @home/ai/claude/settings/default.nix 的 statusLine 管理.
      statusLine = false;
      # claude code 活动跟踪标志(🤖/💬 in wt list).
      activityTrackingHooks = config.programs.worktrunk.claudeCodeIntegration.enable;
      # WorktreeCreate/WorktreeRemove hooks
      worktreeHooks = config.programs.worktrunk.claudeCodeIntegration.enable;
      # 由 @home/ai/agents/skills.nix 统一管理
      # worktrunk 和 wt-switch-create skill
      configurationSkill = false;
      switchCreateSkill = false;
    };
    settings = { };
  };
}
