{
  config,
  lib,
  pkgs,
  ...
}:
[
  # codex 暂时还不支持软链接
  # https://github.com/openai/codex/issues/18863

  # worktrunk, 其中 skill 由 @home/ai/agents/skills.nix 统一管理
  # worktrunk hooks
  # "${pkgs.npins-worktrunk}/plugins/worktrunk-markers"

  # pronytail
  # "${pkgs.npins-ponytail}"
]
