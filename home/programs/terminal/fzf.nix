{
  config,
  lib,
  pkgs,
  ...
}:
{

  programs.fzf = {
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
}
