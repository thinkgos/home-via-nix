{
  config,
  lib,
  pkgs,
  ...
}:
# https://docs.warp.dev/terminal/entry/yaml-workflows/
# 每个文件返回一个 attrset, key 为 workflow 名称, 这里合并所有分类.
lib.mergeAttrsList [
  (import ./git.nix { inherit config lib pkgs; })
  (import ./mysql.nix { inherit config lib pkgs; })
]
