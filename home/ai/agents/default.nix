{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./mcp.nix
    ./skill.nix
  ];

}
