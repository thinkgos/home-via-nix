{
  config,
  lib,
  pkgs,
  ...
}:
[
  # codex 暂时还不支持软链接
  # https://github.com/openai/codex/issues/18863

  # 由 @home/ai/agents/skills.nix 统一管理
  # "${pkgs.npins-worktrunk}/plugins/worktrunk"
  # worktrunk hooks
  "${pkgs.npins-worktrunk}/plugins/worktrunk-markers"
]
