{
  config,
  lib,
  pkgs,
  ...
}:
{
  # mattpocock skills
  # https://github.com/mattpocock/skills
  grill-me = "${pkgs.npins-mattpocock-skills}/skills/productivity/grill-me";

  # worktrunk
  # https://github.com/max-sixty/worktrunk
  worktrunk = "${pkgs.worktrunk}/share/skills/worktrunk/worktrunk";
  wt-switch-create = "${pkgs.worktrunk}/share/skills/worktrunk/wt-switch-create";

  # context7
  # https://github.com/upstash/context7
  context7-cli = "${pkgs.ctx7}//share/skills/ctx7/context7-cli";
  find-docs = "${pkgs.ctx7}//share/skills/ctx7/find-docs";
}
