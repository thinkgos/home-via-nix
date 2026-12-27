{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./git-hook/git-hook.nix
    ./github.nix
    ./worktrunk.nix
  ];

  home.packages = with pkgs; [
    git-xet # gut lfs plugin via xet protocol
    gfold # 跟踪git仓库
    gitlogue # git 提交重放工具
  ];

  # Home Manager is pretty good at managing dotfiles.
  xdg.configFile."git/.gitmessage".text = ''

    # head: <type>(<scope>): <subject>
    # - type: feat, fix, doc, perf, style, refactor, test, chore, security, revert
    # - scope: can be empty (eg. if the change is a global or difficult to assign to a single component)
    # - subject: start with verb (such as 'change'), 50-character line

    # body: 72-character wrapped.
    # This should answer:
    # * Why was this change necessary?
    # * How does it address the problem?
    # * Are there any side effects?

    # footer:
    # - Include a link to the ticket, if any.
    # - BREAKING CHANGE
  '';

  programs = {
    git = {
      enable = true;
      lfs.enable = true;
      ignores = [
        "/.cache/"
        "/.tmp/"
        "/.marscode/"
        "**/.claude/settings.local.json"
        ".env.local"
      ];
      settings = {
        user = {
          name = "thinkgo";
          email = "thinkgo@aliyun.com";
        };
        core = {
          # autocrlf
          # windows和linux换行符差异, 需要配置换行符, windows 是CRLF, linux/mac是LF
          # 保存仓库永远为LF, 在Windows工作空间都是CRLF, 在Mac/Linux工作空间都是LF.
          # 在windows配置`autocrlf = true`, 提交时自动CRLF转LF, 检出时自动将LF转CRLF
          # linux/mac配置`autocrlf = input`, 提交时自动CRLF转LF, 检出时自动将保持LF.
          autocrlf = "input";
          safecrlf = "warn"; # 提交包含混合换行符的文件时给出警告
          editor = "vim";
        };
        pull.rebase = true;
        add.interactive.useBuiltin = false;
        merge.conflictstyle = "diff3";
        diff.colorMoved = "default";
        credential.helper = "store";
        commit.template = "~/.config/git/.gitmessage";
        init.defaultBranch = "main";
      };
    };

    gitui = {
      enable = true;
    };

    delta = {
      enable = true;
      enableGitIntegration = true;
      enableJujutsuIntegration = true;
      options = {
        navigate = true;
        light = false;
        side-by-side = true;
      };
    };

    git-cliff = {
      enable = true;
      settings = {

      };
    };

    jujutsu = {
      enable = true;
      ediff = config.programs.vim.enable;
      settings = {
        user = {
          name = "thinkgo";
          email = "thinkgo@aliyun.com";
        };
        ui = {
          editor = "vim";
        };
      };
    };

    jjui = {
      enable = true;
      settings = {

      };
    };
  };
}
