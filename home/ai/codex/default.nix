{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.file.".codex/model-catalog" = {
    source = ./model-catalog;
    recursive = true;
  };

  # https://learn.chatgpt.com/docs/configuration
  # https://learn.chatgpt.com/zh-Hans/docs/configuration
  # https://nix-community.github.io/home-manager/options/home-manager/programs/codex.html
  programs.codex = {
    enable = true;
    enableMcpIntegration = false;
    marketplaces = import ./marketplaces.nix { inherit config lib pkgs; };
    plugins = import ./plugins.nix { inherit config lib pkgs; };
    #  https://github.com/openai/codex/blob/main/codex-rs/config.md
    mutableSettings = true;
    settings = import ./settings { inherit config lib pkgs; };
    profiles = import ./profiles.nix { inherit config lib pkgs; };
    # 全局上下文, # CODEX_HOME/AGENTS.md
    # context = "";
    # 全局上下文覆盖值, # CODEX_HOME/AGENTS.override.md
    # 默认使用 AGENTS.override.md 而不是 AGENTS.md, 目前内容一致
    contextOverride = ../agents/memory.md;
    hooks = import ./hooks.nix { inherit config lib pkgs; };
    rules = import ./rules.nix { inherit config lib pkgs; };
    skills = import ../agents/skills.nix { inherit config lib pkgs; };
  };

  # codex 不读取软链接形式的规则文件, 见 https://github.com/openai/codex/issues/32658
  # 因此把规则合并写入真实文件, 每次激活都重新生成以保持与 rules/ 一致.
  home.activation.create-codex-rules = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    file=${config.home.homeDirectory}/.codex/rules/merged.rules
    mkdir -p "$(dirname "$file")"
    cat <<'EOF' > "$file"
    ${builtins.readFile ./rules/git.rules}
    ${builtins.readFile ./rules/non-effect.rules}
    EOF
  '';

  # 解决 codex pluins 暂时不支持软链接
  # @./plugins.nix
  # codex plugin add ponytail@ponytail
  # codex plugin add worktrunk-markers@worktrunk
  home.activation.active-codex-plugins-as-local = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    copy_plugin_as_local() {
      local src=$1 dest_path=$2
      local dest="${config.home.homeDirectory}/.codex/plugins/cache/$dest_path"
      rm -rf "$dest"
      mkdir -p "$dest"
      cp -af "$src/." "$dest"
      chmod -R u+w "$dest/." 2>/dev/null || true
    }

    copy_plugin_as_local "${pkgs.npins-worktrunk}/plugins/worktrunk-markers" "worktrunk/worktrunk-markers/local"
    copy_plugin_as_local "${pkgs.npins-ponytail}" "ponytail/ponytail/local"
  '';
}
