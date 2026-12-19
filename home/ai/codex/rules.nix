{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 验证规则: codex execpolicy check --rules ~/.codex/rules/<name>.rules <check-command>
  # BUG: 软链接暂不生效, see https://github.com/openai/codex/issues/32658

  git = ./rules/git.rules;
  non-effect = ./rules/non-effect.rules;
}
