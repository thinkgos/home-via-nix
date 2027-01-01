{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.chromium = {
    enable = true;
    package = pkgs.google-chrome;
    commandLineArgs = [ ];
    nativeMessagingHosts = [ ];
    dictionaries = [ ];
    extensions = [ ];
  };
  programs.google-chrome.nativeMessagingHosts = [ ];
}
