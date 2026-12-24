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
}
