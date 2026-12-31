{
  config,
  lib,
  pkgs,
  ...
}:
{

  home.shellAliases = {
    ns = "${pkgs.nix-search-tv}/bin/nix-search-tv print | ${pkgs.fzf}/bin/fzf --preview '${pkgs.nix-search-tv}/bin/nix-search-tv preview {}' --scheme history";
  };
  home.packages = with pkgs; [
    # nix # use default nix
    nixd
    nil
    nixfmt
    nixfmt-tree
    npins
    # fast-nix-gc
  ];

  # https://github.com/3timeslazy/nix-search-tv
  # https://tonybtw.com/community/nix-search-tv/
  # https://nix-community.github.io/home-manager/options/home-manager/programs/nix-search-tv.html?highlight=nix-search-tv#opt-programs.nix-search-tv.package
  programs.nix-search-tv = {
    enable = true;
    enableTelevisionIntegration = false;
    # https://github.com/3timeslazy/nix-search-tv?tab=readme-ov-file#configuration
    settings = {
      indexes = [
        "nixpkgs"
        "home-manager"
        "nur"
      ];
      # 应多久检查一次更新并运行一次
      # default: 1 week (168h)
      update_interval = "168h";
      # 缓存路径
      # default: $XDG_CACHE_HOME/nix-search-tv
      # cache_dir = "";
      # 在等待索引生成时是否显示横幅
      enable_waiting_message = true;
    };
  };
}
