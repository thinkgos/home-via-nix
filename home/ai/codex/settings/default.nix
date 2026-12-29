{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://learn.chatgpt.com/zh-Hans/docs/config-file/config-reference

  model_providers = import ./model_providers.nix { };
  approval_policy = "on-request";
  approvals_reviewer = "user";
  web_search = "disabled";
  sandbox_mode = "workspace-write";
  # Extra settings used only when sandbox_mode = "workspace-write".
  sandbox_workspace_write = {
    network_access = true; # 允许出站网络访问
    exclude_tmpdir_env_var = false; # 不允许写 $TMPDIR
    exclude_slash_tmp = false; # 不允许写 /tmp
    # writable_roots = []; # 额外允许写入的根目录
  };
  tui = import ./tui.nix { };
  # 托管的自动审查要求
  # auto_review = {
  #   ignore_rules = [ ];
  #   required_on_models = [ ];
  # };
  plugins = {
    # "worktrunk-markers@home-manager".enabled = true;
    # "ponytail@home-manager".enabled = true;

    "worktrunk-markers@worktrunk".enabled = true;
    "ponytail@ponytail".enabled = true;
  };
  desktop = import ./desktop.nix { };
  features = {
    local_thread_store_compression = true;
    standalone_web_search = true;
    plugins = true;
  };
}
