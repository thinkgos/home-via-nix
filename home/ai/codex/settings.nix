{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://learn.chatgpt.com/zh-Hans/docs/config-file/config-reference

  model_providers = {
    mimo = {
      name = "Xiaomi MiMo";
      base_url = "https://api.xiaomimimo.com/v1";
      wire_api = "responses";
      env_key = "AI_MIMO_API_KEY";
    };
    mimo-tp = {
      name = "Xiaomi MiMo Token Plan";
      base_url = "https://token-plan-cn.xiaomimimo.com/v1";
      wire_api = "responses";
      env_key = "AI_MIMO_TP_API_KEY";
    };
    deepseek = {
      name = "DeepSeek";
      base_url = "https://api.deepseek.com";
      wire_api = "responses";
      env_key = "AI_DEEPSEEK_API_KEY";
    };
  };
  approval_policy = "on-request";
  approvals_reviewer = "user";
  web_search = "disabled";
  # sandbox_mode = "workspace-write";
  # Extra settings used only when sandbox_mode = "workspace-write".
  sandbox_workspace_write = {
    network_access = true; # 允许出站网络访问
    exclude_tmpdir_env_var = false; # 不允许写 $TMPDIR
    exclude_slash_tmp = false; # 不允许写 /tmp
    # writable_roots = []; # 额外允许写入的根目录
  };
  tui = {
    status_line = [
      "model-with-reasoning"
      "project-name"
      "git-branch"
      "branch-changes"
      "approval-mode"
      "task-progress"
      "provider"
      "context-usage"
      "total-input-tokens"
      "total-output-tokens"
      "used-tokens"
    ];
    terminal_title = [
      "project-name"
      "status"
      "run-state"
    ];
  };
  # 托管的自动审查要求
  # auto_review = {
  #   ignore_rules = [ ];
  #   required_on_models = [ ];
  # };
  desktop = {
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
    codeFontSize = 12;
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
      fonts = { };
      semanticColors = {
        diffAdded = "#a6e3a1";
        diffRemoved = "#f38ba8";
        skill = "#cba6f7";
      };
    };
  };
  features = {
    local_thread_store_compression = true;
    standalone_web_search = true;
    plugins = true;
  };
}
