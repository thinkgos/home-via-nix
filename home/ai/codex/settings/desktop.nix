{ }: {
  # General
  localeOverride = "en-US";

  defaultTerminalLocation = "bottom";
  preventSleepWhileRunning = true;
  open-in-target-preferences.global = "zed";
  # Composer
  show-context-window-usage = true;
  composerEnterBehavior = "enter";
  followUpQueueMode = "steer";
  # Notifications
  notifications-turn-mode = "unfocused";
  notifications-permissions-enabled = true;
  notifications-questions-enabled = true;
  notifications-dot-enabled = true;
  notifications-sound = "default";
  # Appearance
  appearanceTheme = "system";
  appearanceDarkCodeThemeId = "catppuccin";
  appearanceDiffMarkerStyle = "color";
  usePointerCursors = true;
  codeFontSize = 12;
  sansFontSize = 14;
  # Git
  git-pull-request-merge-method = "squash";
  git-always-force-push = false;
  git-create-pull-request-as-draft = true;
  # Git Worktrees
  worktree-auto-cleanup-enabled = true;
  worktree-upstream-refresh-mode = "best-effort";
  worktree-keep-count = 10;
  appearanceDarkChromeTheme = {
    accent = "#cba6f7";
    accentSource = "custom";
    contrast = 60;
    ink = "#cdd6f4";
    opaqueWindows = false;
    surface = "#1e1e2e";
    fonts = {
      ui = "JetBrainsMono Nerd Font Mono";
      content = "JetBrainsMono Nerd Font Mono";
      code = "JetBrainsMono Nerd Font Mono";
    };
    semanticColors = {
      diffAdded = "#a6e3a1";
      diffRemoved = "#f38ba8";
      skill = "#cba6f7";
    };
  };
}
