{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    boring # ssh tunnel manager https://github.com/alebeck/boring
    termscp # A feature rich terminal UI file transfer  https://github.com/veeso/termscp
  ];

  programs = {
    carapace = {
      enable = false;
      enableZshIntegration = true;
      enableNushellIntegration = true;
    };

    direnv = {
      enable = true;
      enableZshIntegration = true;
      enableNushellIntegration = true;
      silent = false;
      mise.enable = true;
      nix-direnv.enable = true;
    };

    zoxide = {
      enable = true;
      enableZshIntegration = true;
      enableNushellIntegration = true;
    };

    atuin = {
      enable = true;
      enableZshIntegration = true;
      enableNushellIntegration = true;
      flags = [ "--disable-up-arrow" ];
    };

    fzf = {
      enable = true;
      enableZshIntegration = true;
      defaultCommand = "fd --hidden";
      changeDirWidget = {
        command = "fd --hidden";
        options = [
          "--walker-skip .git,node_modules,target"
          "--preview 'tree -C -L 3 {}'"
        ];
      };
      historyWidget = {
        command = "";
        options = [ ];
      };
    };

    skim = {
      enable = true;
    };

    yazi = {
      enable = true;
      enableZshIntegration = true;
      enableNushellIntegration = true;
      shellWrapperName = "y";
      extraPackages = with pkgs; [ glow ];
    };
  };
}
