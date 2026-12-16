{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  system = pkgs.stdenv.hostPlatform.system;
in
final: prev: {
  phonto = inputs.phonto.packages.${system}.default;
  anyrun = inputs.anyrun.packages.${system}.anyrun-with-all-plugins;
  anyrun-plugins = inputs.anyrun-plugins.packages.${system}.anyrun-plugins;
  ie-r = inputs.ie-r.packages.${system}.default;
  lan-mouse = inputs.lan-mouse.packages.${system}.default;
  kache = inputs.kache.packages.${system}.default;
  goup-rs = inputs.goup-rs.packages.${system}.default;
  warp-terminal = prev.warp-terminal.override { waylandSupport = true; };

  # hyprland
  hyprland = inputs.hyprland.packages.${system}.hyprland;
  xdg-desktop-portal-hyprland = inputs.hyprland.packages.${system}.xdg-desktop-portal-hyprland;
  hypr-kcs = inputs.hypr-kcs.packages.${system}.default;

  # niri
  # niri = final.niri-unstable;
  niri = final.niri-stable;
  piri = inputs.piri.packages.${system}.default;
  nirimod = inputs.nirimod.packages.${system}.default;
}
