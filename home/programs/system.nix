{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    #! 基础工具
    tree # 目录树
    nmap # 网络扫描工具
    netcat-openbsd # nc 网络工具
    curl # 网络请求工具
    wget # 网络下载工具
    tmux # 终端多路复用工具
    jq # json美化过滤
    yq # yaml美化过滤
    fastfetch # 系统信息查看工具
    inxi # 系统信息查看工具
    net-tools # 网络工具集
    smartmontools # 硬盘监控

    #! 命令行替代工具
    eza # 替代ls
    ripgrep # 替代grep
    fd # 替代find
    dust # 替代du
    bat # 替代cat

    #! 通用工具
    tokei # 统计代码行数
    glow # markdown预览器
    bottom # 图形化进程/系统监控器
    btop # 图形化进程/系统监控器
    typos # 检查拼写错误
    mdbook # 从markdown文档生成book
    trash-cli # 回收站
    parallel # 并行执行命令
    imagemagick # 图片处理工具集
    navi # 交互式命令行工具提示
    chezmoi # 管理dotfiles
    ncdu # 磁盘分析工具
    kondo # 软件项目缓存清理工具
    oxker # docker查看和管理

    #! 加密用
    # mkdir -p ~/.config/sops/age
    # age-keygen -o ~/.config/sops/age/keys.txt
    # age-keygen -y ~/.config/sops/age/keys.txt
    age
    sops
  ];
}
