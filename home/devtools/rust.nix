{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    cargo-deny # 检查依赖项
    cargo-udeps # 检查未使用的依赖
    cargo-shear # 检测和删除未使用的依赖
    cargo-audit # 检查依赖项安全
    cargo-tarpaulin # 测试覆盖率工具
    cargo-expand # 宏展开
    cargo-nextest # 并行测试运行器

    cargo-cross # 跨平台编译Rust程序
    cargo-update # 检查更新已安装可执行文件
    cargo-zigbuild # 跨平台编译Rust程序, 使用zig作为后端
    cargo-generate # 从模板生成Rust项目
    cargo-bloat # 检查二进制文件中的大依赖项
    cargo-binutils # llvm二进制工具
    # cargo-semver-checks # 检查crate是否符合语义版本规范
    # tokio-console # tokio任务调试工具
    rustup # rust版本管理
  ];

  # cargo
  # https://nix-community.github.io/home-manager/options/home-manager/programs/cargo.html#opt-programs.cargo
  programs.cargo = {
    enable = true;
    # use rustup's cargo
    package = null;
    cargoHome = null;
    settings = {
      source = {
        crates-io = {
          registry = "https://github.com/rust-lang/crates.io-index";
          replace-with = "rsproxy-sparse";
        };
        rsproxy-sparse = {
          registry = "sparse+https://rsproxy.cn/index/";
        };
      };

      registries = {
        bfsu.index = "https://mirrors.bfsu.edu.cn/git/crates.io-index.git";
        bfsu-sparse.index = "sparse+https://mirrors.bfsu.edu.cn/crates.io-index/";
        cernet.index = "https://mirrors.cernet.edu.cn/crates.io-index.git";
        cernet-sparse.index = "sparse+https://mirrors.cernet.edu.cn/crates.io-index/";
        cqu-sparse.index = "sparse+https://mirrors.cqu.edu.cn/crates.io-index/";
        nju.index = "https://mirror.nju.edu.cn/git/crates.io-index.git";
        rsproxy.index = "https://rsproxy.cn/crates.io-index";
        rsproxy-sparse.index = "sparse+https://rsproxy.cn/index/";
        sjtu.index = "https://mirrors.sjtug.sjtu.edu.cn/git/crates.io-index";
        sjtu-sparse.index = "sparse+https://mirrors.sjtug.sjtu.edu.cn/crates.io-index/";
        tuna.index = "https://mirrors.tuna.tsinghua.edu.cn/git/crates.io-index.git";
        tuna-sparse.index = "sparse+https://mirrors.tuna.tsinghua.edu.cn/crates.io-index/";
        ustc.index = "https://mirrors.ustc.edu.cn/crates.io-index";
        ustc-sparse.index = "sparse+https://mirrors.ustc.edu.cn/crates.io-index/";
        zju-sparse.index = "sparse+https://mirrors.zju.edu.cn/crates.io-index/";
      };

      build = {
        rustc-wrapper = "${pkgs.kache}/bin/kache";
        # rustc-wrapper = "${pkgs.sccache}/bin/sccache";
        # target.x86_64-unknown-linux-gnu = {
        #   linker = "clang";
        #   rustflags = [
        #     "-C"
        #     "link-arg=-fuse-ld=mold"
        #   ];
        # };
      };

      net.git-fetch-with-cli = false;

      alias = {
        build-fast = [
          "build"
          "--config"
          "build.rustc-wrapper=\"${pkgs.sccache}/bin/sccache\""
          "--config"
          "target.x86_64-unknown-linux-gnu.linker=\"clang\""
          "--config"
          "target.x86_64-unknown-linux-gnu.rustflags=[\"-C\", \"link-arg=-fuse-ld=mold\"]"
        ];
        install-fast = [
          "install"
          "--config"
          "build.rustc-wrapper=\"${pkgs.sccache}/bin/sccache\""
          "--config"
          "target.x86_64-unknown-linux-gnu.linker=\"clang\""
          "--config"
          "target.x86_64-unknown-linux-gnu.rustflags=[\"-C\", \"link-arg=-fuse-ld=mold\"]"
        ];
        run-fast = [
          "run"
          "--config"
          "build.rustc-wrapper=\"${pkgs.sccache}/bin/sccache\""
          "--config"
          "target.x86_64-unknown-linux-gnu.linker=\"clang\""
          "--config"
          "target.x86_64-unknown-linux-gnu.rustflags=[\"-C\", \"link-arg=-fuse-ld=mold\"]"
        ];
        build-faster = [
          "build"
          "--config"
          "build.rustc-wrapper=\"${pkgs.kache}/bin/kache\""
          "--config"
          "target.x86_64-unknown-linux-gnu.linker=\"clang\""
          "--config"
          "target.x86_64-unknown-linux-gnu.rustflags=[\"-C\", \"link-arg=-fuse-ld=mold\"]"
        ];
        install-faster = [
          "install"
          "--config"
          "build.rustc-wrapper=\"${pkgs.kache}/bin/kache\""
          "--config"
          "target.x86_64-unknown-linux-gnu.linker=\"clang\""
          "--config"
          "target.x86_64-unknown-linux-gnu.rustflags=[\"-C\", \"link-arg=-fuse-ld=mold\"]"
        ];
        run-faster = [
          "run"
          "--config"
          "build.rustc-wrapper=\"${pkgs.kache}/bin/kache\""
          "--config"
          "target.x86_64-unknown-linux-gnu.linker=\"clang\""
          "--config"
          "target.x86_64-unknown-linux-gnu.rustflags=[\"-C\", \"link-arg=-fuse-ld=mold\"]"
        ];
      };
    };
  };
}
